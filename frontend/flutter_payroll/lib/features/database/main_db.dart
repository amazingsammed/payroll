import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';


enum QueryResponseType { json, protobuf }

ApiService myDatabase = ApiService._instance;
class ApiService {
  static final ApiService _instance = ApiService._internal();

  factory ApiService() => _instance;

  ApiService._internal() {
    _dio.options.baseUrl = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 15);
    _dio.options.receiveTimeout = const Duration(seconds: 15);
    _dio.options.responseType = ResponseType.plain;

    // Add token automatically if present
    _dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      options.headers['Content-Type'] = 'application/json';
      options.headers['Accept'] = 'application/json';
      if (kDebugMode) {
        print('→ ${options.method} ${options.uri}');
      }
      handler.next(options);
    }, onError: (DioException error, ErrorInterceptorHandler handler) {
      String userMessage = 'An unexpected error occurred';

      if (error.response != null) {
        // Server errors (4xx, 5xx)
        final data = error.response?.data;
        try {
          final Map<String, dynamic> results =
              data is Map<String, dynamic> ? data : jsonDecode(data as String);
          userMessage = results['message'] ??
              results['error'] ??
              'Server error: ${error.response?.statusCode}';
        } catch (_) {
          userMessage = 'Server error: ${error.response?.statusCode}';
        }
      } else {
        // Network issues
        switch (error.type) {
          case DioExceptionType.connectionTimeout:
          case DioExceptionType.sendTimeout:
          case DioExceptionType.receiveTimeout:
            userMessage = 'Connection timeout. Please try again.';
            break;
          case DioExceptionType.badResponse:
            userMessage = 'Invalid response from server';
            break;
          default:
            userMessage = 'No internet connection';
        }
      }
      final enrichedError = error.copyWith(message: userMessage);

      handler.next(enrichedError);
    }));
  }

  final Dio _dio = Dio();

  static String get baseUrl {
    const String debugUrl = "http://localhost/mystore_laravel2/public/api/v1";
    //const String v1 = "http://localhost/mystore_laravel2/public/api/v1";
    const String productionUrl = "https://api.sammedtechnologies.com/public/api/v1";

    return kDebugMode ? debugUrl : productionUrl;
  }

  static String? token;

  static String encodeToBase64(dynamic protobufMessage) {
    final bytes = protobufMessage.writeToBuffer();
    return base64Encode(bytes);
  }

  Future<T> _decodeResponse<T>(
    String responseData,
    T Function(Uint8List) parser,
  ) async
  {
    try {
      final Map<String, dynamic> json = jsonDecode(responseData);

      if (json['success'] != true) {
        throw ApiException(json['message'] ?? 'Unknown API error');
      }

      final String base64Data = json['data'];
debugPrint(base64Data.toString());
      final bytes = base64Decode(base64Data);
      return parser(bytes);
    } on FormatException catch (e) {
      throw ApiException('Invalid response format: $e');
    } catch (e) {
      throw ApiException('Failed to parse response: $e');
    }
  }

  Future<dynamic> _decodeJsonResponse<T>(
    String responseData,
  ) async
  {
    try {
      final Map<String, dynamic> json = jsonDecode(responseData);

      // if (json['success'] != true) {
      //   throw ApiException(json['message'] ?? 'Unknown API error');
      // }else if(json['success'] == false){
      //   return json['message'];
      // }
      return json;
    } on FormatException catch (e) {
      throw ApiException('Invalid response format: $e');
    } catch (e) {
      throw ApiException('Failed to parse response: $e');
    }
  }

  // Generic POST
  // Future<T?> post<T>(
  //   String path, {
  //   QueryResponseType queryResponseType = QueryResponseType.protobuf,
  //   required String base64Payload,
  //   T Function(Uint8List)? responseParser,
  // }) async
  // {
  //   try {
  //
  //     debugPrint(base64Payload.toString());
  //
  //     final response = await _dio.post<String>(
  //       path,
  //       data: base64Payload,
  //     );
  //
  //
  //
  //     if (response.statusCode != 200) {
  //       throw ApiException('POST request failed: $response');
  //     }
  //     if (queryResponseType==QueryResponseType.json) {
  //       return await _decodeJsonResponse(response.data!); // Fire-and-forget
  //     }
  //
  //     if (responseParser == null) throw ApiException('No response parser');
  //
  //     if (response.data == null || response.data!.isEmpty) {
  //       throw ApiException('Empty response from server');
  //     }
  //
  //     return await _decodeResponse(response.data!, responseParser);
  //   } on DioException catch(e) {
  //     debugPrint(e.response.toString());
  //     if(e.response != null) {
  //       final data = e.response!.data;
  //       return data is Map<String, dynamic> ? data : jsonDecode(data as String);
  //     }
  //     rethrow;
  //   } catch (e) {
  //     debugPrint("POST failed");
  //     throw ApiException('$e');
  //   }
  // }

  Future<T?> postData<T>(
       { required String path,
        QueryResponseType queryResponseType = QueryResponseType.json,
         String? base64Payload,
        required Map<String, dynamic> data,
        T Function(Uint8List)? responseParser,
      }) async
  {
    try {

      debugPrint(jsonEncode(data).toString());

      final response = await _dio.post<String>(
        path,
        data: jsonEncode(data),
      );

      final statusCode = response.statusCode ?? 0;
      if (statusCode < 200 || statusCode >= 300) {
        throw ApiException('POST request failed: $response');
      }

      // 204 No Content (and other empty-body successes) carry no payload to
      // decode, so treat them as a successful no-op.
      if (statusCode == 204 || response.data == null || response.data!.isEmpty) {
        return null;
      }

      if (queryResponseType==QueryResponseType.json) {
        return await _decodeJsonResponse(response.data!); // Fire-and-forget
      }

      if (responseParser == null) throw ApiException('No response parser');

      return await _decodeResponse(response.data!, responseParser);
    } on DioException catch(e) {
      debugPrint(e.response.toString());
      if(e.response != null) {
        final data = e.response!.data;
        return data is Map<String, dynamic> ? data : jsonDecode(data as String);
      }
      rethrow;
    } catch (e) {
      debugPrint("POST failed");
      throw ApiException('$e');
    }
  }

  // Generic GET
//   Future<T> get<T>(
//     String path, {
//     QueryResponseType queryResponseType = QueryResponseType.protobuf,
//     Map<String, dynamic>? queryParameters,
//      T Function(Uint8List)? parser,
//   }) async
//   {
//     try {
//       final response = await _dio.get<String>(
//         path,
//         queryParameters: queryParameters,
//       );
// debugPrint(response.toString());
//       if (queryResponseType==QueryResponseType.json) {
//         return await _decodeJsonResponse(response.data!); // Fire-and-forget
//       }
//
//
//       if (response.data == null || response.data!.isEmpty) {
//         throw ApiException('Empty response from server');
//       }
//
//       return await _decodeResponse(response.data!, parser!);
//     } on DioException {
//       rethrow;
//     } catch (e) {
//       debugPrint("GET failed");
//       throw ApiException('$e');
//     }
//   }

  Future<T> getData<T>(
      { required String path,
        QueryResponseType queryResponseType = QueryResponseType.json,
        Map<String, dynamic>? params,
        T Function(Uint8List)? parser,
      }) async
  {
    try {
      final response = await _dio.get<String>(
        path,
        queryParameters: params,
      );

      if (kDebugMode) {
        print(response);
      }

      if (queryResponseType==QueryResponseType.json) {
        return  jsonDecode(response.data!); // Fire-and-forget
      }


      if (response.data == null || response.data!.isEmpty) {
        throw ApiException('Empty response from server');
      }

      return await _decodeResponse(response.data!, parser!);
    } on DioException {
      rethrow;
    } catch (e) {
      debugPrint("GET failed");
      throw ApiException('$e');
    }
  }

  // PATCH, PUT — similar pattern
  // Future patch<T>(
  //   String path, {
  //   QueryResponseType queryResponseType = QueryResponseType.protobuf,
  //   required String base64Payload,
  //   T Function(Uint8List)? responseParser,
  // }) async
  // {
  //   try {
  //     final response = await _dio.patch<String>(
  //       path,
  //       data: base64Payload,
  //     );
  //     if (queryResponseType==QueryResponseType.json) {
  //       return await _decodeJsonResponse(response.data!); // Fire-and-forget
  //     }else{
  //
  //     if (responseParser == null) throw ApiException('No response parser');
  //     if (response.data == null) throw ApiException('No response data');
  //
  //     return await _decodeResponse(response.data!, responseParser);
  //     }
  //
  //   } on DioException catch(e) {
  //     if(e.response != null) {
  //       final data = e.response!.data;
  //       return data is Map<String, dynamic> ? data : jsonDecode(data as String);
  //     }
  //     rethrow;
  //   } catch (e) {
  //     debugPrint("PATCH failed");
  //     throw ApiException('$e');
  //   }
  // }

  Future patchData<T>(
       { required String path,
        QueryResponseType queryResponseType = QueryResponseType.json,
         String? base64Payload,
         required Map<String, dynamic> data,
        T Function(Uint8List)? responseParser,
      }) async
  {
    try {
      final response = await _dio.patch<String>(
        path,
        data: base64Payload??jsonEncode(data),
      );
      if (queryResponseType==QueryResponseType.json) {
        return await _decodeJsonResponse(response.data!); // Fire-and-forget
      }else{

        if (responseParser == null) throw ApiException('No response parser');
        if (response.data == null) throw ApiException('No response data');

        return await _decodeResponse(response.data!, responseParser);
      }

    } on DioException catch(e) {
      if(e.response != null) {
        final data = e.response!.data;
        throw ApiException(data);
      }
      rethrow;
    } catch (e) {
      debugPrint("PATCH failed");
      throw ApiException('$e');
    }
  }

  Future deleteData<T>(
      { required String path,
        QueryResponseType queryResponseType = QueryResponseType.json,
        T Function(Uint8List)? responseParser,
      }) async
  {
    try {
      final response = await _dio.delete<String>(
        path
      );
      if (queryResponseType==QueryResponseType.json) {
        return await _decodeJsonResponse(response.data!); // Fire-and-forget
      }else{

        if (responseParser == null) throw ApiException('No response parser');
        if (response.data == null) throw ApiException('No response data');

        return await _decodeResponse(response.data!, responseParser);
      }

    } on DioException catch(e) {
      if(e.response != null) {
        final data = e.response!.data;
        return data is Map<String, dynamic> ? data : jsonDecode(data as String);
      }
      rethrow;
    } catch (e) {
      debugPrint("PATCH failed");
      throw ApiException('$e');
    }
  }

  Future<T?> put<T>(
    String path, {
    QueryResponseType queryResponseType = QueryResponseType.protobuf,
    required String base64Payload,
    T Function(Uint8List)? responseParser,
  }) async
  {
    try {
      final response = await _dio.put<String>(
        path,
        data: base64Payload,
      );

      if (queryResponseType==QueryResponseType.json) {
        return await _decodeJsonResponse(response.data!); // Fire-and-forget
      }

      if (responseParser == null) throw ApiException('No response parser');
      if (response.data == null) throw ApiException('No response data');

      return await _decodeResponse(response.data!, responseParser);
    } on DioException {
      rethrow;
    } catch (e) {
      debugPrint("PUT failed");
      throw ApiException('$e');
    }
  }
}


extension SafeApiCall<T> on Future<T> {
  Future<T?> safeCall({
    void Function(String)? onApiError,
    void Function(String)? onNetworkError,
    void Function(Object, StackTrace)? onUnexpectedError,
  }) async {
    try {
      return await this;
    } on ApiException catch (e) {
      debugPrint('API Error: ${e.message}');
      onApiError?.call(e.message);
      return null;
    } on DioException catch (e) {
      final msg = e.message ?? 'Connection failed';
      debugPrint('Network Error: $msg');
      onNetworkError?.call(msg);
      return null;
    } catch (e, s) {
      debugPrint('Unexpected: $e\n$s');
      onUnexpectedError?.call(e, s);
      return null;
    }
  }
}

// class Testing {
//   final ApiService api = ApiService();
//
//   Future<Voucher?> addItem() async {
//     var voucher = Voucher()
//       ..uuid = "Ghana"
//       ..type = VoucherType.SALES
//       ..info = (VoucherInfo()
//         ..number = "1102"
//         ..narration = "Nice ")
//       ..accounting.addAll([
//         for (int i = 0; i < 2; i++)
//           (AccountEntry()
//             ..accountId = "Sales"
//             ..amount = -202.2
//             ..type = AccountEntryType.DEBIT),
//       ])
//       ..inventories.addAll([
//         for (int i = 0; i < 3; i++)
//           (TrnInventory()
//             ..productId = "Inventory"
//             ..amount = 202.2
//             ..type = InventoryTrnType.INWARD),
//       ]);
//
//     final result = await api
//         .post<Voucher>(
//           '/test',
//           base64Payload: ApiService.encodeToBase64(voucher),
//           responseParser: (bytes) => Voucher.fromBuffer(bytes),
//         )
//         .safeCall();
//
//     print(result?.toProto3Json());
//     return result;
//   }
// }

class ApiRoute {
  final String item = "/items";
  final String itemCategory = "/item_category";
  final String itemGroup = "/item_group";
  final String UnitofMeasure = "/item_unit";
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

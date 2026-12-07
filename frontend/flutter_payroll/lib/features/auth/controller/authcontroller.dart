import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../models/user.pb.dart';
import '../../../shared/error/failure.dart';
import '../../../shared/ui/snackbars.dart';
import '../../database/main_db.dart';

AuthController get authController => Get.find<AuthController>();

class AuthController extends GetxController with GetTickerProviderStateMixin {
  late TabController tabController;
  late TabController usertabController;

  @override
  void onInit() {
    tabController = TabController(length: 3, vsync: this);
    usertabController = TabController(length: 2, vsync: this);
    super.onInit();
  }


  var currentProfile = UserP().obs;
  final ApiService api = ApiService();
  var currentHomePage = 0.obs;





  String get createdby => authController.currentProfile.value.userid;


  var loading = false.obs;
  var loadingStoreSelection = false.obs;

  Future<bool> signIn({required String email, required String password}) async {
    var user = UserP()
      ..email = email
      ..password = password;

    var result2 = await api.postData(path: '/login', data: user.toProto3Json() as Map<String,dynamic>);

    if (result2['success']==null||result2['success'] == false) {
      return false;
    }
    var result = result2['data'];
    print(result2['data']);



    ApiService.token = result2['token'];
    currentProfile.value = result.user;
    return true;
  }

  Future<Either<String, String>> createUser(UserP user) async {
    loading.value = true;
    var response = await api.postData(path: '/users', data: user.toProto3Json() as Map<String,dynamic>);

    // final response = await api.post(
    //   '/users',
    //   base64Payload: ApiService.encodeToBase64(user),
    //   queryResponseType: QueryResponseType.json,
    // );

    loading.value = false;
    if (response['success'] == true) {
      await showSuccessSnackbar(message: response['message']);
      return Right(response['message']);
    } else {
      await showErrorSnackbar(message: response['message']);
      return Left(response['message']);
    }
  }



  Future<Either<Failure, String>> updateProfile(UserP profile) async {
    loading.value = true;
    final response = await api.patchData(path: '/users/${profile.userid}',
        data: profile.toProto3Json() as Map<String,dynamic>,
        );
    loading.value = false;
    if (response['success'] == true) {
      await showSuccessSnackbar(message: response['message']);
      return Right(response['message']);
    } else {
      showErrorSnackbar(message: response['message']);
      return Left(response['message']);
    }
  }


}



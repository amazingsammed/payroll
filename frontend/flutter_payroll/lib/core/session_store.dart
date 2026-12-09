import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SessionStore {
  SessionStore._();

  static final SessionStore instance = SessionStore._();
  static const _storage = FlutterSecureStorage();

  String? token;
  int? businessId;
  Map<String, dynamic>? user;
  List<int> businessIds = const [];
  List<String> permissions = const [];
  List<String> roles = const [];

  bool get isAuthenticated => token != null && token!.isNotEmpty;

  bool can(String permission) => permissions.contains(permission);

  Future<void> load() async {
    token = await _storage.read(key: 'token');
    final business = await _storage.read(key: 'business');
    businessId = business == null ? null : int.tryParse(business);
    final rawUser = await _storage.read(key: 'user');
    if (rawUser != null) {
      user = jsonDecode(rawUser) as Map<String, dynamic>;
      _hydrate(user!);
    }
  }

  Future<void> save({required String token, required Map<String, dynamic> user, required int businessId}) async {
    this.token = token;
    this.businessId = businessId;
    this.user = user;
    _hydrate(user);

    await _storage.write(key: 'token', value: token);
    await _storage.write(key: 'business', value: '$businessId');
    await _storage.write(key: 'user', value: jsonEncode(user));
  }

  Future<void> updateUser(Map<String, dynamic> user) async {
    this.user = user;
    _hydrate(user);
    await _storage.write(key: 'user', value: jsonEncode(user));
  }

  Future<void> clear() async {
    token = null;
    businessId = null;
    user = null;
    businessIds = const [];
    permissions = const [];
    roles = const [];
    await _storage.deleteAll();
  }

  void _hydrate(Map<String, dynamic> user) {
    permissions = (user['permissions'] as List<dynamic>? ?? []).map((value) => value.toString()).toList();
    roles = (user['roles'] as List<dynamic>? ?? [])
        .map((role) => (role as Map<String, dynamic>)['slug']?.toString() ?? '')
        .where((slug) => slug.isNotEmpty)
        .toList();
    businessIds = (user['businesses'] as List<dynamic>? ?? []).map((value) => int.tryParse(value.toString()) ?? 0).toList();
    businessId ??= int.tryParse(user['bus_id']?.toString() ?? '');
  }

  String get displayName => user?['name']?.toString() ?? 'Employee';
  String get email => user?['email']?.toString() ?? '';
  int? get employeeId => int.tryParse(user?['employee_id']?.toString() ?? '');
}

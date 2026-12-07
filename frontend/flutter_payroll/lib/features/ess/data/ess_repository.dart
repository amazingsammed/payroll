import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api_client.dart';

class EssRepository {
  final ApiClient _api = ApiClient.instance;

  Future<Map<String, dynamic>> login(String email, String password) async {
    final data = await _api.post('/auth/login', data: {
      'email': email,
      'password': password,
      'device_name': 'flutter-mobile',
    });
    return Map<String, dynamic>.from(data as Map);
  }

  Future<Map<String, dynamic>> me() async {
    return Map<String, dynamic>.from(await _api.get('/auth/me') as Map);
  }

  Future<Map<String, dynamic>> dashboard() async {
    return Map<String, dynamic>.from(await _api.get('/me/dashboard') as Map);
  }

  Future<List<dynamic>> payslips({int page = 1}) async {
    final data = await _api.get('/payslips', query: {'mine': 1, 'page': page});
    return List<dynamic>.from(data as List? ?? const []);
  }

  Future<Map<String, dynamic>> employeeProfile() async {
    return Map<String, dynamic>.from(await _api.get('/me/employee') as Map);
  }

  Future<List<dynamic>> leaveBalances() async {
    return List<dynamic>.from(await _api.get('/leave/balances') as List? ?? const []);
  }

  Future<List<dynamic>> leaveTypes() async {
    return List<dynamic>.from(await _api.get('/leave/types') as List? ?? const []);
  }

  Future<List<dynamic>> leaveApplications() async {
    final data = await _api.get('/leave/applications');
    if (data is Map && data['data'] is List) return List<dynamic>.from(data['data'] as List);
    return List<dynamic>.from(data as List? ?? const []);
  }

  Future<void> applyLeave({required int leaveTypeId, required String startDate, required String endDate, String? reason}) async {
    await _api.post('/leave/applications', data: {
      'leave_type_id': leaveTypeId,
      'start_date': startDate,
      'end_date': endDate,
      'reason': reason,
    });
  }

  Future<void> decideLeave(int id, bool approve, {String? reason}) async {
    if (approve) {
      await _api.post('/leave/applications/$id/approve');
    } else {
      await _api.post('/leave/applications/$id/reject', data: {'rejection_reason': reason ?? 'Rejected in mobile approval queue'});
    }
  }

  Future<List<dynamic>> timesheets() async {
    final data = await _api.get('/timesheets');
    if (data is Map && data['data'] is List) return List<dynamic>.from(data['data'] as List);
    return List<dynamic>.from(data as List? ?? const []);
  }

  Future<void> submitTimesheet(Map<String, dynamic> payload) async {
    await _api.post('/timesheets', data: payload);
  }

  Future<void> submitApproval(int timesheetId, bool approve, {String? comments}) async {
    if (approve) {
      await _api.post('/timesheets/$timesheetId/approve');
    } else {
      await _api.post('/timesheets/$timesheetId/reject', data: {'comments': comments ?? 'Rejected in mobile approval queue'});
    }
  }

  Future<List<dynamic>> overtime() async {
    final data = await _api.get('/overtime');
    if (data is Map && data['data'] is List) return List<dynamic>.from(data['data'] as List);
    return List<dynamic>.from(data as List? ?? const []);
  }

  Future<Map<String, dynamic>> clockIn() async {
    return Map<String, dynamic>.from(await _api.post('/attendance/clock-in') as Map);
  }

  Future<Map<String, dynamic>> clockOut() async {
    return Map<String, dynamic>.from(await _api.post('/attendance/clock-out') as Map);
  }

  Future<List<dynamic>> attendance() async {
    final data = await _api.get('/attendance');
    if (data is Map && data['data'] is List) return List<dynamic>.from(data['data'] as List);
    return List<dynamic>.from(data as List? ?? const []);
  }

  Future<List<dynamic>> loans() async {
    final data = await _api.get('/loans');
    if (data is Map && data['data'] is List) return List<dynamic>.from(data['data'] as List);
    return List<dynamic>.from(data as List? ?? const []);
  }

  Future<List<dynamic>> notifications() async {
    final data = await _api.get('/me/notifications');
    if (data is Map && data['data'] is List) return List<dynamic>.from(data['data'] as List);
    return List<dynamic>.from(data as List? ?? const []);
  }

  Future<void> markNotificationRead(String id) async {
    await _api.post('/me/notifications/$id/read');
  }

  Future<void> logout() async {
    try {
      await _api.post('/auth/logout');
    } catch (_) {
      // Local session must still be cleared if the network is unavailable.
    }
  }
}

class OfflineQueue {
  OfflineQueue._();

  static final OfflineQueue instance = OfflineQueue._();
  static const _key = 'pending_timesheets';

  Future<void> enqueue(Map<String, dynamic> draft) async {
    final prefs = await SharedPreferences.getInstance();
    final items = prefs.getStringList(_key) ?? [];
    items.add(jsonEncode(draft));
    await prefs.setStringList(_key, items);
  }

  Future<List<Map<String, dynamic>>> pending() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_key) ?? [])
        .map((item) => Map<String, dynamic>.from(jsonDecode(item) as Map))
        .toList();
  }

  Future<void> removeAt(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final items = prefs.getStringList(_key) ?? [];
    if (index >= 0 && index < items.length) {
      items.removeAt(index);
      await prefs.setStringList(_key, items);
    }
  }

  Future<int> sync(EssRepository repository) async {
    final items = await pending();
    var synced = 0;

    for (var index = items.length - 1; index >= 0; index--) {
      try {
        await repository.submitTimesheet(items[index]);
        await removeAt(index);
        synced++;
      } catch (_) {
        // Keep the draft for a later retry; never discard a captured timesheet.
      }
    }

    return synced;
  }
}

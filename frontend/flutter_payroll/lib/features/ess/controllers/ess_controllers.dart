import 'package:get/get.dart';

import '../../../core/api_client.dart';
import '../../../core/session_store.dart';
import '../data/ess_repository.dart';

class AuthController extends GetxController {
  final EssRepository _repository = EssRepository();

  final loading = false.obs;
  final error = RxnString();
  final email = 'ama.mensah@samtech.com'.obs;
  final password = 'Password@123'.obs;

  SessionStore get session => SessionStore.instance;
  bool get isAuthenticated => session.isAuthenticated;

  Future<bool> login() async {
    loading.value = true;
    error.value = null;
    try {
      final data = await _repository.login(email.value.trim(), password.value);
      final user = Map<String, dynamic>.from(data['user'] as Map);
      await session.save(
        token: data['token'] as String,
        user: user,
        organizationId: int.tryParse(user['organization_id']?.toString() ?? '') ?? 0,
      );
      return true;
    } on ApiException catch (exception) {
      error.value = exception.message;
    } catch (exception) {
      error.value = 'Unable to sign in. Check your connection and try again.';
    } finally {
      loading.value = false;
    }
    return false;
  }

  Future<void> logout() async {
    await _repository.logout();
    await session.clear();
    Get.offAllNamed('/login');
  }
}

class DashboardController extends GetxController {
  final EssRepository _repository = EssRepository();

  final loading = true.obs;
  final data = <String, dynamic>{}.obs;
  final error = RxnString();
  final clocking = false.obs;
  final offlinePending = 0.obs;

  @override
  void onInit() {
    super.onInit();
    refreshDashboard();
  }

  Future<void> refreshDashboard() async {
    loading.value = true;
    error.value = null;
    try {
      final response = await _repository.dashboard();
      data.assignAll(response);
      await _syncOffline();
    } on ApiException catch (exception) {
      error.value = exception.message;
    } catch (_) {
      error.value = 'Unable to load your dashboard.';
    } finally {
      loading.value = false;
    }
  }

  Future<void> _syncOffline() async {
    final items = await OfflineQueue.instance.pending();
    offlinePending.value = items.length;
    if (items.isNotEmpty) {
      final synced = await OfflineQueue.instance.sync(_repository);
      if (synced > 0) {
        offlinePending.value = (await OfflineQueue.instance.pending()).length;
      }
    }
  }

  Future<void> clockIn() async {
    clocking.value = true;
    error.value = null;
    try {
      await _repository.clockIn();
      await refreshDashboard();
    } on ApiException catch (exception) {
      error.value = exception.message;
    } catch (_) {
      error.value = 'Clock-in requires a network connection.';
    } finally {
      clocking.value = false;
    }
  }

  Future<void> clockOut() async {
    clocking.value = true;
    error.value = null;
    try {
      await _repository.clockOut();
      await refreshDashboard();
    } on ApiException catch (exception) {
      error.value = exception.message;
    } catch (_) {
      error.value = 'Clock-out requires a network connection.';
    } finally {
      clocking.value = false;
    }
  }
}

class PayslipController extends GetxController {
  final EssRepository _repository = EssRepository();
  final loading = true.obs;
  final error = RxnString();
  final payslips = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = null;
    try {
      final response = await _repository.payslips();
      payslips.assignAll(response.map((item) => Map<String, dynamic>.from(item as Map)));
    } on ApiException catch (exception) {
      error.value = exception.message;
    } catch (_) {
      error.value = 'Unable to load payslips.';
    } finally {
      loading.value = false;
    }
  }
}

class LeaveController extends GetxController {
  final EssRepository _repository = EssRepository();
  final loading = true.obs;
  final saving = false.obs;
  final error = RxnString();
  final balances = <Map<String, dynamic>>[].obs;
  final applications = <Map<String, dynamic>>[].obs;
  final types = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = null;
    try {
      final results = await Future.wait([
        _repository.leaveBalances(),
        _repository.leaveApplications(),
        _repository.leaveTypes(),
      ]);
      balances.assignAll(results[0].map((item) => Map<String, dynamic>.from(item as Map)));
      applications.assignAll(results[1].map((item) => Map<String, dynamic>.from(item as Map)));
      types.assignAll(results[2].map((item) => Map<String, dynamic>.from(item as Map)));
    } on ApiException catch (exception) {
      error.value = exception.message;
    } catch (_) {
      error.value = 'Unable to load leave information.';
    } finally {
      loading.value = false;
    }
  }

  Future<bool> apply({required int typeId, required DateTime start, required DateTime end, String? reason}) async {
    saving.value = true;
    error.value = null;
    try {
      await _repository.applyLeave(
        leaveTypeId: typeId,
        startDate: _date(start),
        endDate: _date(end),
        reason: reason,
      );
      await load();
      return true;
    } on ApiException catch (exception) {
      error.value = exception.message;
    } catch (_) {
      error.value = 'Unable to submit the leave application.';
    } finally {
      saving.value = false;
    }
    return false;
  }

  String _date(DateTime value) => value.toIso8601String().substring(0, 10);
}

class TimesheetController extends GetxController {
  final EssRepository _repository = EssRepository();
  final loading = true.obs;
  final submitting = false.obs;
  final error = RxnString();
  final success = RxnString();
  final timesheets = <Map<String, dynamic>>[].obs;
  final offlinePending = 0.obs;
  final weekStart = DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1)).obs;
  final normalHours = <int, double>{}.obs;
  final overtimeHours = <int, double>{}.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  List<DateTime> get days => List.generate(7, (index) => weekStart.value.add(Duration(days: index)));

  Future<void> load() async {
    loading.value = true;
    error.value = null;
    try {
      final response = await _repository.timesheets();
      timesheets.assignAll(response.map((item) => Map<String, dynamic>.from(item as Map)));
      offlinePending.value = (await OfflineQueue.instance.pending()).length;
    } catch (_) {
      error.value = 'Unable to load timesheets.';
    } finally {
      loading.value = false;
    }
  }

  void previousWeek() {
    weekStart.value = weekStart.value.subtract(const Duration(days: 7));
    normalHours.clear();
    overtimeHours.clear();
  }

  void nextWeek() {
    weekStart.value = weekStart.value.add(const Duration(days: 7));
    normalHours.clear();
    overtimeHours.clear();
  }

  Future<void> submit() async {
    final lines = <Map<String, dynamic>>[];
    for (var index = 0; index < days.length; index++) {
      final normal = normalHours[index] ?? 0;
      final overtime = overtimeHours[index] ?? 0;
      if (normal <= 0 && overtime <= 0) continue;
      lines.add({
        'work_date': _date(days[index]),
        'normal_hours': normal,
        'overtime_hours': overtime,
      });
    }

    if (lines.isEmpty) {
      error.value = 'Enter hours for at least one day.';
      return;
    }

    submitting.value = true;
    error.value = null;
    success.value = null;

    final payload = {
      'week_start': _date(days.first),
      'week_end': _date(days.last),
      'lines': lines,
    };

    try {
      await _repository.submitTimesheet(payload);
      success.value = 'Timesheet submitted for supervisor approval.';
      normalHours.clear();
      overtimeHours.clear();
      await load();
    } catch (exception) {
      await OfflineQueue.instance.enqueue(payload);
      offlinePending.value = (await OfflineQueue.instance.pending()).length;
      success.value = 'Saved offline. It will be submitted when the connection returns.';
    } finally {
      submitting.value = false;
    }
  }

  Future<void> syncOffline() async {
    final synced = await OfflineQueue.instance.sync(_repository);
    offlinePending.value = (await OfflineQueue.instance.pending()).length;
    if (synced > 0) {
      success.value = '$synced offline timesheet(s) synchronized.';
      await load();
    }
  }

  String _date(DateTime value) => value.toIso8601String().substring(0, 10);
}

class ApprovalsController extends GetxController {
  final EssRepository _repository = EssRepository();
  final loading = true.obs;
  final error = RxnString();
  final timesheets = <Map<String, dynamic>>[].obs;
  final leave = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = null;
    try {
      final results = await Future.wait([_repository.timesheets(), _repository.leaveApplications()]);
      timesheets.assignAll(results[0]
          .map((item) => Map<String, dynamic>.from(item as Map))
          .where((item) => ['submitted', 'review'].contains(item['status']))
          .toList());
      leave.assignAll(results[1]
          .map((item) => Map<String, dynamic>.from(item as Map))
          .where((item) => item['status'] == 'pending')
          .toList());
    } catch (_) {
      error.value = 'Unable to load approval queues.';
    } finally {
      loading.value = false;
    }
  }

  Future<void> decideTimesheet(int id, bool approve) async {
    try {
      await _repository.submitApproval(id, approve);
      await load();
    } on ApiException catch (exception) {
      error.value = exception.message;
    }
  }

  Future<void> decideLeave(int id, bool approve) async {
    try {
      await _repository.decideLeave(id, approve);
      await load();
    } on ApiException catch (exception) {
      error.value = exception.message;
    }
  }
}

class ProfileController extends GetxController {
  final EssRepository _repository = EssRepository();
  final loading = true.obs;
  final error = RxnString();
  final profile = <String, dynamic>{}.obs;
  final loans = <Map<String, dynamic>>[].obs;
  final notifications = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = null;
    try {
      final results = await Future.wait([
        _repository.employeeProfile(),
        _repository.loans(),
        _repository.notifications(),
      ]);
      profile.assignAll(results[0] as Map<String, dynamic>);
      loans.assignAll((results[1] as List).map((item) => Map<String, dynamic>.from(item as Map)));
      notifications.assignAll((results[2] as List).map((item) => Map<String, dynamic>.from(item as Map)));
    } catch (_) {
      error.value = 'Unable to load profile.';
    } finally {
      loading.value = false;
    }
  }
}

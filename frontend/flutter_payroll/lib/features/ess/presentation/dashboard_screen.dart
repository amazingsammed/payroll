import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/session_store.dart';
import '../controllers/ess_controllers.dart';
import 'widgets.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late final DashboardController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(DashboardController());
  }

  @override
  Widget build(BuildContext context) {
    final session = SessionStore.instance;

    return RefreshIndicator(
      onRefresh: controller.refreshDashboard,
      child: Obx(() {
        if (controller.loading.value && controller.data.isEmpty) {
          return const LoadingView(label: 'Loading your workspace');
        }

        final data = controller.data;
        final employee = Map<String, dynamic>.from(data['employee'] as Map? ?? const {});
        final payslip = data['latest_payslip'] == null ? null : Map<String, dynamic>.from(data['latest_payslip'] as Map);
        final attendance = Map<String, dynamic>.from(data['attendance_this_month'] as Map? ?? const {});
        final balances = List<dynamic>.from(data['leave_balances'] as List? ?? const []);
        final pendingLeave = List<dynamic>.from(data['pending_leave'] as List? ?? const []);
        final loans = List<dynamic>.from(data['loans'] as List? ?? const []);
        final recentTimesheets = List<dynamic>.from(data['recent_timesheets'] as List? ?? const []);

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hello, ${employee['name']?.toString().split(' ').first ?? session.displayName.split(' ').first}',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
                      const SizedBox(height: 2),
                      Text('${employee['job_title'] ?? 'Employee'} · ${employee['department'] ?? ''}',
                          style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                    ],
                  ),
                ),
                if ((data['unread_notifications'] ?? 0) > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(color: const Color(0xFFFFF7ED), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFFED7AA))),
                    child: Text('${data['unread_notifications']} new', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFFB45309))),
                  ),
              ],
            ),
            if (controller.offlinePending.value > 0) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFFFFFBEB), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFFDE68A))),
                child: Row(
                  children: [
                    const Icon(Icons.cloud_off_rounded, size: 18, color: Color(0xFFB45309)),
                    const SizedBox(width: 8),
                    Expanded(child: Text('${controller.offlinePending.value} timesheet draft(s) waiting to sync', style: const TextStyle(fontSize: 11, color: Color(0xFF92400E)))),
                    TextButton(onPressed: () => Get.find<TimesheetController>().syncOffline(), child: const Text('Sync')),
                  ],
                ),
              ),
            ],
            if (controller.error.value != null) ...[
              const SizedBox(height: 12),
              InlineError(message: controller.error.value!),
            ],
            const SizedBox(height: 16),
            AppSectionHeader(
              title: 'Latest payslip',
              subtitle: payslip == null ? 'No published payslip yet' : 'Period ${payslip['period']}',
              action: payslip == null ? null : const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Color(0xFF94A3B8)),
            ),
            AppCard(
              color: const Color(0xFF064E3B),
              child: payslip == null
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text('Your payslip will appear here once payroll is approved and published.', style: TextStyle(color: Color(0xFFD1FAE5), fontSize: 12, height: 1.4)),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('NET PAY', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1, color: Color(0xFF6EE7B7))),
                        const SizedBox(height: 4),
                        Text(money(payslip['net']), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(child: _DarkMetric(label: 'Gross', value: money(payslip['gross']))),
                            Expanded(child: _DarkMetric(label: 'Published', value: shortDate(payslip['published_at']))),
                          ],
                        ),
                      ],
                    ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                MetricTile(label: 'PRESENT', value: '${attendance['present'] ?? 0} days', icon: Icons.check_circle_outline),
                const SizedBox(width: 10),
                MetricTile(label: 'ABSENT', value: '${attendance['absent'] ?? 0} days', icon: Icons.cancel_outlined, tone: const Color(0xFFBE123C)),
                const SizedBox(width: 10),
                MetricTile(label: 'LOANS', value: loans.isEmpty ? 'None' : money(loans.first['balance']), icon: Icons.account_balance_wallet_outlined),
              ],
            ),
            const SizedBox(height: 16),
            AppSectionHeader(title: 'Attendance', subtitle: 'Clock in and out from your phone'),
            AppCard(
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: (attendance['open_clock_in'] == true ? const Color(0xFFFEF3C7) : const Color(0xFFD1FAE5)), borderRadius: BorderRadius.circular(12)),
                    child: Icon(attendance['open_clock_in'] == true ? Icons.timer_outlined : Icons.fingerprint_rounded,
                        color: attendance['open_clock_in'] == true ? const Color(0xFFB45309) : const Color(0xFF047857)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(attendance['open_clock_in'] == true ? 'You are clocked in' : 'Ready to start your day',
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF0F172A))),
                        const Text('Server time is used and recorded in the audit trail.', style: TextStyle(fontSize: 10, color: Color(0xFF64748B))),
                      ],
                    ),
                  ),
                  Obx(() {
                    if (controller.clocking.value) {
                      return const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2));
                    }
                    return FilledButton(
                      style: FilledButton.styleFrom(minimumSize: const Size(86, 38), padding: const EdgeInsets.symmetric(horizontal: 14)),
                      onPressed: attendance['open_clock_in'] == true ? controller.clockOut : controller.clockIn,
                      child: Text(attendance['open_clock_in'] == true ? 'Clock out' : 'Clock in', style: const TextStyle(fontSize: 12)),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AppSectionHeader(title: 'Leave balances', subtitle: '${pendingLeave.length} pending application(s)'),
            if (balances.isEmpty)
              const AppCard(child: EmptyView(title: 'No leave balances', subtitle: 'Balances appear once leave types are configured.', icon: Icons.beach_access_outlined))
            else
              SizedBox(
                height: 96,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: balances.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final balance = Map<String, dynamic>.from(balances[index] as Map);
                    final leaveType = Map<String, dynamic>.from(balance['leave_type'] as Map? ?? const {});
                    return Container(
                      width: 140,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(leaveType['name']?.toString() ?? 'Leave', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF64748B))),
                          const Spacer(),
                          Text('${balance['balance_days'] ?? 0}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF047857))),
                          Text('of ${balance['entitled_days'] ?? 0} days left', style: const TextStyle(fontSize: 9, color: Color(0xFF94A3B8))),
                        ],
                      ),
                    );
                  },
                ),
              ),
            if (recentTimesheets.isNotEmpty) ...[
              const SizedBox(height: 16),
              AppSectionHeader(title: 'Recent timesheets'),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: recentTimesheets.take(3).map((item) {
                    final sheet = Map<String, dynamic>.from(item as Map);
                    return ListTile(
                      dense: true,
                      title: Text('${shortDate(sheet['week_start'])} – ${shortDate(sheet['week_end'])}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                      subtitle: Text('${sheet['total_normal_hours']}h normal · ${sheet['total_overtime_hours']}h overtime', style: const TextStyle(fontSize: 10)),
                      trailing: StatusChip(status: sheet['status']?.toString() ?? 'draft'),
                    );
                  }).toList(),
                ),
              ),
            ],
          ],
        );
      }),
    );
  }
}

class _DarkMetric extends StatelessWidget {
  const _DarkMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: const TextStyle(fontSize: 9, letterSpacing: 0.8, color: Color(0xFF6EE7B7))),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
      ],
    );
  }
}

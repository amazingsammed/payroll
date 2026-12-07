import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/ess_controllers.dart';
import 'widgets.dart';

class ApprovalsScreen extends StatefulWidget {
  const ApprovalsScreen({super.key});

  @override
  State<ApprovalsScreen> createState() => _ApprovalsScreenState();
}

class _ApprovalsScreenState extends State<ApprovalsScreen> {
  late final ApprovalsController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(ApprovalsController());
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.load,
      child: Obx(() {
        if (controller.loading.value && controller.timesheets.isEmpty && controller.leave.isEmpty) {
          return const LoadingView(label: 'Loading approval queues');
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          children: [
            if (controller.error.value != null) InlineError(message: controller.error.value!),
            AppSectionHeader(title: 'Timesheets', subtitle: '${controller.timesheets.length} awaiting review'),
            if (controller.timesheets.isEmpty)
              const AppCard(child: EmptyView(title: 'No timesheets to approve', subtitle: 'Submitted sheets appear here.', icon: Icons.task_alt_outlined))
            else
              ...controller.timesheets.map((item) {
                final sheet = Map<String, dynamic>.from(item);
                final employee = Map<String, dynamic>.from(sheet['employee'] as Map? ?? const {});
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(employee['full_name']?.toString() ?? 'Employee', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                                  Text('${shortDate(sheet['week_start'])} – ${shortDate(sheet['week_end'])}', style: const TextStyle(fontSize: 10, color: Color(0xFF64748B))),
                                  Text('${sheet['total_normal_hours']}h normal · ${sheet['total_overtime_hours']}h overtime', style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
                                ],
                              ),
                            ),
                            StatusChip(status: sheet['status']?.toString() ?? 'submitted'),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => controller.decideTimesheet(int.parse(sheet['id'].toString()), false),
                                child: const Text('Reject', style: TextStyle(color: Color(0xFFBE123C))),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: FilledButton(
                                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(42)),
                                onPressed: () => controller.decideTimesheet(int.parse(sheet['id'].toString()), true),
                                child: const Text('Approve'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
            const SizedBox(height: 8),
            AppSectionHeader(title: 'Leave requests', subtitle: '${controller.leave.length} pending'),
            if (controller.leave.isEmpty)
              const AppCard(child: EmptyView(title: 'No leave to approve', subtitle: 'Pending leave requests appear here.', icon: Icons.event_available_outlined))
            else
              ...controller.leave.map((item) {
                final application = Map<String, dynamic>.from(item);
                final employee = Map<String, dynamic>.from(application['employee'] as Map? ?? const {});
                final type = Map<String, dynamic>.from(application['leave_type'] as Map? ?? const {});
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(employee['full_name']?.toString() ?? 'Employee', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                                  Text('${type['name']} · ${application['days']} days', style: const TextStyle(fontSize: 11, color: Color(0xFF475569))),
                                  Text('${shortDate(application['start_date'])} – ${shortDate(application['end_date'])}', style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
                                ],
                              ),
                            ),
                            StatusChip(status: application['status']?.toString() ?? 'pending'),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => controller.decideLeave(int.parse(application['id'].toString()), false),
                                child: const Text('Reject', style: TextStyle(color: Color(0xFFBE123C))),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: FilledButton(
                                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(42)),
                                onPressed: () => controller.decideLeave(int.parse(application['id'].toString()), true),
                                child: const Text('Approve'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        );
      }),
    );
  }
}

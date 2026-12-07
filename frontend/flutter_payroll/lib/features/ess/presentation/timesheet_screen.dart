import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/ess_controllers.dart';
import 'widgets.dart';

class TimesheetScreen extends StatefulWidget {
  const TimesheetScreen({super.key});

  @override
  State<TimesheetScreen> createState() => _TimesheetScreenState();
}

class _TimesheetScreenState extends State<TimesheetScreen> {
  late final TimesheetController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(TimesheetController());
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.load,
      child: Obx(() {
        if (controller.loading.value && controller.timesheets.isEmpty) {
          return const LoadingView(label: 'Loading timesheets');
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 90),
          children: [
            if (controller.error.value != null) InlineError(message: controller.error.value!),
            if (controller.success.value != null)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFFECFDF5), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFA7F3D0))),
                child: Text(controller.success.value!, style: const TextStyle(color: Color(0xFF047857), fontSize: 12)),
              ),
            if (controller.offlinePending.value > 0)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFFFFFBEB), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFFDE68A))),
                child: Row(
                  children: [
                    const Icon(Icons.cloud_off_rounded, size: 18, color: Color(0xFFB45309)),
                    const SizedBox(width: 8),
                    Expanded(child: Text('${controller.offlinePending.value} draft(s) saved offline', style: const TextStyle(fontSize: 11, color: Color(0xFF92400E)))),
                    TextButton(onPressed: controller.syncOffline, child: const Text('Sync now')),
                  ],
                ),
              ),
            AppSectionHeader(
              title: 'Capture week',
              subtitle: 'Submitted hours require supervisor approval before payroll.',
              action: Row(
                children: [
                  IconButton(onPressed: controller.previousWeek, icon: const Icon(Icons.chevron_left_rounded)),
                  Text(shortDate(controller.days.first), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                  IconButton(onPressed: controller.nextWeek, icon: const Icon(Icons.chevron_right_rounded)),
                ],
              ),
            ),
            ...List.generate(controller.days.length, (index) {
              final day = controller.days[index];
              final normal = controller.normalHours[index] ?? 0;
              final overtime = controller.overtimeHours[index] ?? 0;
              final isWeekend = day.weekday >= 6;

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  color: isWeekend ? const Color(0xFFF8FAFC) : Colors.white,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 52,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(dayName(day), style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: isWeekend ? const Color(0xFF94A3B8) : const Color(0xFF334155))),
                            Text('${day.day}', style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
                          ],
                        ),
                      ),
                      Expanded(child: _stepper('Normal', normal, (value) => controller.normalHours[index] = value)),
                      const SizedBox(width: 8),
                      Expanded(child: _stepper('Overtime', overtime, (value) => controller.overtimeHours[index] = value)),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 10),
            Obx(() => FilledButton.icon(
                  onPressed: controller.submitting.value ? null : controller.submit,
                  icon: controller.submitting.value
                      ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Icon(Icons.send_rounded, size: 18),
                  label: Text(controller.submitting.value ? 'Submitting…' : 'Submit timesheet'),
                )),
            const SizedBox(height: 20),
            const AppSectionHeader(title: 'Recent submissions'),
            if (controller.timesheets.isEmpty)
              const AppCard(child: EmptyView(title: 'No timesheets yet', subtitle: 'Capture your first week above.', icon: Icons.schedule_outlined))
            else
              ...controller.timesheets.take(8).map((item) {
                final sheet = Map<String, dynamic>.from(item);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: AppCard(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined, size: 16, color: Color(0xFF64748B)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${shortDate(sheet['week_start'])} – ${shortDate(sheet['week_end'])}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                              Text('${sheet['total_normal_hours']}h normal · ${sheet['total_overtime_hours']}h overtime', style: const TextStyle(fontSize: 10, color: Color(0xFF64748B))),
                            ],
                          ),
                        ),
                        StatusChip(status: sheet['status']?.toString() ?? 'draft'),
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

  Widget _stepper(String label, double value, ValueChanged<double> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: const TextStyle(fontSize: 8, letterSpacing: 0.5, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
        const SizedBox(height: 2),
        Row(
          children: [
            _stepButton(Icons.remove, () => onChanged((value - 1).clamp(0, 24).toDouble())),
            Expanded(child: Text(value.toStringAsFixed(value % 1 == 0 ? 0 : 1), textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700))),
            _stepButton(Icons.add, () => onChanged((value + 1).clamp(0, 24).toDouble())),
          ],
        ),
      ],
    );
  }

  Widget _stepButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(7)),
        child: Icon(icon, size: 14, color: const Color(0xFF475569)),
      ),
    );
  }
}

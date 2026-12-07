import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/ess_controllers.dart';
import 'widgets.dart';

class LeaveScreen extends StatefulWidget {
  const LeaveScreen({super.key});

  @override
  State<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends State<LeaveScreen> {
  late final LeaveController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(LeaveController());
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.load,
      child: Obx(() {
        if (controller.loading.value && controller.applications.isEmpty) {
          return const LoadingView(label: 'Loading leave');
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 80),
          children: [
            if (controller.error.value != null) InlineError(message: controller.error.value!),
            const AppSectionHeader(title: 'Balances', subtitle: 'Current entitlement and usage'),
            if (controller.balances.isEmpty)
              const AppCard(child: EmptyView(title: 'No leave balances', subtitle: 'Contact HR to configure your leave entitlement.', icon: Icons.beach_access_outlined))
            else
              ...controller.balances.map((item) {
                final balance = Map<String, dynamic>.from(item);
                final type = Map<String, dynamic>.from(balance['leave_type'] as Map? ?? const {});
                final entitled = double.tryParse(balance['entitled_days']?.toString() ?? '0') ?? 0;
                final used = double.tryParse(balance['used_days']?.toString() ?? '0') ?? 0;
                final remaining = double.tryParse(balance['balance_days']?.toString() ?? '0') ?? 0;
                final progress = entitled <= 0 ? 0.0 : (remaining / entitled).clamp(0.0, 1.0);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text(type['name']?.toString() ?? 'Leave', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13))),
                            Text('${remaining.toStringAsFixed(1)} days left', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: Color(0xFF047857))),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(value: progress.toDouble(), minHeight: 6, backgroundColor: const Color(0xFFF1F5F9), color: const Color(0xFF10B981)),
                        ),
                        const SizedBox(height: 5),
                        Text('${used.toStringAsFixed(1)} used of ${entitled.toStringAsFixed(1)} entitled', style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
                      ],
                    ),
                  ),
                );
              }),
            const SizedBox(height: 10),
            AppSectionHeader(
              title: 'Applications',
              subtitle: '${controller.applications.length} record(s)',
              action: FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(104, 38), padding: const EdgeInsets.symmetric(horizontal: 12)),
                onPressed: () => _applyDialog(),
                child: const Text('Apply', style: TextStyle(fontSize: 12)),
              ),
            ),
            if (controller.applications.isEmpty)
              const AppCard(child: EmptyView(title: 'No leave applications', subtitle: 'Submit a request and track its approval status.', icon: Icons.event_available_outlined))
            else
              ...controller.applications.map((item) {
                final application = Map<String, dynamic>.from(item);
                final type = Map<String, dynamic>.from(application['leave_type'] as Map? ?? const {});
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    child: Row(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(10)),
                          child: Icon(type['is_paid'] == false ? Icons.money_off_outlined : Icons.event_note_outlined, size: 18, color: const Color(0xFF475569)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(type['name']?.toString() ?? 'Leave', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                              Text('${shortDate(application['start_date'])} – ${shortDate(application['end_date'])}', style: const TextStyle(fontSize: 10, color: Color(0xFF64748B))),
                              if (application['reason'] != null) Text(application['reason'].toString(), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            StatusChip(status: application['status']?.toString() ?? 'pending'),
                            const SizedBox(height: 4),
                            Text('${application['days']} days', style: const TextStyle(fontSize: 10, color: Color(0xFF64748B))),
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

  Future<void> _applyDialog() async {
    if (controller.types.isEmpty) {
      await controller.load();
    }
    if (!mounted) return;

    var selectedType = controller.types.isNotEmpty ? int.tryParse(controller.types.first['id'].toString()) : null;
    DateTime start = DateTime.now().add(const Duration(days: 1));
    DateTime end = start.add(const Duration(days: 2));
    final reason = TextEditingController();

    final submitted = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Apply for leave'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  initialValue: selectedType,
                  decoration: const InputDecoration(labelText: 'Leave type'),
                  items: controller.types
                      .map((type) => DropdownMenuItem<int>(
                            value: int.tryParse(type['id'].toString()),
                            child: Text(type['name']?.toString() ?? '', style: const TextStyle(fontSize: 13)),
                          ))
                      .toList(),
                  onChanged: (value) => setDialogState(() => selectedType = value),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final picked = await showDatePicker(context: context, initialDate: start, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 730)));
                          if (picked != null) setDialogState(() => start = picked);
                        },
                        child: Text(DateFormat('dd MMM').format(start)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final picked = await showDatePicker(context: context, initialDate: end.isBefore(start) ? start : end, firstDate: start, lastDate: DateTime.now().add(const Duration(days: 730)));
                          if (picked != null) setDialogState(() => end = picked);
                        },
                        child: Text(DateFormat('dd MMM').format(end)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(controller: reason, maxLines: 2, decoration: const InputDecoration(labelText: 'Reason (optional)')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(100, 42)),
              onPressed: () async {
                if (selectedType == null) return;
                final success = await controller.apply(typeId: selectedType!, start: start, end: end, reason: reason.text.trim().isEmpty ? null : reason.text.trim());
                if (success && context.mounted) Navigator.pop(context, true);
              },
              child: Obx(() => controller.saving.value
                  ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Text('Submit')),
            ),
          ],
        ),
      ),
    );

    if (submitted == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Leave application submitted for approval.')));
    }
  }
}

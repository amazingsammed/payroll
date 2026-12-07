import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/ess_controllers.dart';
import 'widgets.dart';

class PayslipsScreen extends StatefulWidget {
  const PayslipsScreen({super.key});

  @override
  State<PayslipsScreen> createState() => _PayslipsScreenState();
}

class _PayslipsScreenState extends State<PayslipsScreen> {
  late final PayslipController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(PayslipController());
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.load,
      child: Obx(() {
        if (controller.loading.value && controller.payslips.isEmpty) {
          return const LoadingView(label: 'Loading payslips');
        }
        if (controller.error.value != null) {
          return ListView(padding: const EdgeInsets.all(16), children: [InlineError(message: controller.error.value!)]);
        }
        if (controller.payslips.isEmpty) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: const [
              AppCard(
                child: EmptyView(
                  title: 'No published payslips',
                  subtitle: 'Your payslip becomes available after payroll is approved and published.',
                  icon: Icons.receipt_long_outlined,
                ),
              ),
            ],
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          itemCount: controller.payslips.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final payslip = controller.payslips[index];
            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => _showDetail(payslip),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(color: const Color(0xFFECFDF5), borderRadius: BorderRadius.circular(11)),
                          child: const Icon(Icons.description_outlined, color: Color(0xFF047857), size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Payslip ${payslip['period_code']}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF0F172A))),
                              Text(payslip['payslip_number']?.toString() ?? '', style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
                            ],
                          ),
                        ),
                        Text(money(payslip['net_pay']), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xFF047857))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(child: _mini('Gross', money(payslip['gross_pay']))),
                        Expanded(child: _mini('Deductions', money(payslip['total_deductions']))),
                        Expanded(child: _mini('Published', shortDate(payslip['published_at']))),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _mini(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: const TextStyle(fontSize: 9, letterSpacing: 0.6, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF334155))),
      ],
    );
  }

  void _showDetail(Map<String, dynamic> payslip) {
    final snapshot = Map<String, dynamic>.from(payslip['snapshot'] as Map? ?? const {});
    final earnings = List<dynamic>.from(snapshot['earnings'] as List? ?? const []);
    final deductions = List<dynamic>.from(snapshot['deductions'] as List? ?? const []);
    final taxBands = List<dynamic>.from(snapshot['tax_bands'] as List? ?? const []);
    final ytd = Map<String, dynamic>.from(snapshot['ytd'] as Map? ?? const {});
    final employer = snapshot['employer']?.toString();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF8FAFC),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        maxChildSize: 0.95,
        builder: (context, scrollController) => ListView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          children: [
            Center(
              child: Container(width: 40, height: 4, decoration: BoxDecoration(color: const Color(0xFFCBD5E1), borderRadius: BorderRadius.circular(4))),
            ),
            const SizedBox(height: 16),
            Text('Payslip · ${payslip['period_code']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
            Text(employer ?? '', style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
            const SizedBox(height: 14),
            AppCard(
              color: const Color(0xFF064E3B),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('NET PAY', style: TextStyle(fontSize: 10, letterSpacing: 1, color: Color(0xFF6EE7B7), fontWeight: FontWeight.w700)),
                  Text(money(payslip['net_pay']), style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const AppSectionHeader(title: 'Earnings'),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  ...earnings.map((item) {
                    final row = Map<String, dynamic>.from(item as Map);
                    return _row(row['name']?.toString() ?? '', money(row['amount']));
                  }),
                  _row('Gross pay', money(payslip['gross_pay']), bold: true),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const AppSectionHeader(title: 'Deductions'),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  ...deductions.map((item) {
                    final row = Map<String, dynamic>.from(item as Map);
                    return _row('${row['name']}${row['statutory'] == true ? ' · statutory' : ''}', money(row['amount']));
                  }),
                  _row('Total deductions', money(payslip['total_deductions']), bold: true),
                ],
              ),
            ),
            if (taxBands.isNotEmpty) ...[
              const SizedBox(height: 16),
              const AppSectionHeader(title: 'PAYE bands applied', subtitle: 'Progressive marginal calculation'),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: taxBands.map((item) {
                    final band = Map<String, dynamic>.from(item as Map);
                    return _row('${double.tryParse(band['rate']?.toString() ?? '0')?.toStringAsFixed(2)}% on ${money(band['taxable_amount'])}', money(band['tax_amount']));
                  }).toList(),
                ),
              ),
            ],
            if (ytd.isNotEmpty) ...[
              const SizedBox(height: 16),
              const AppSectionHeader(title: 'Year to date'),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _row('Gross earnings', money(ytd['gross'])),
                    _row('PAYE', money(ytd['paye'])),
                    _row('Pension', money(ytd['pension'])),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 10),
            const Text('This payslip is computer generated. Figures use the statutory schedule effective for the payroll period.',
                style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8), height: 1.4)),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          Expanded(child: Text(label, style: TextStyle(fontSize: 12, color: bold ? const Color(0xFF0F172A) : const Color(0xFF475569), fontWeight: bold ? FontWeight.w700 : FontWeight.w400))),
          Text(value, style: TextStyle(fontSize: 12, fontWeight: bold ? FontWeight.w700 : FontWeight.w600, color: const Color(0xFF0F172A))),
        ],
      ),
    );
  }
}

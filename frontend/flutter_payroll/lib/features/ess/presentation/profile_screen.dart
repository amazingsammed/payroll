import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/session_store.dart';
import '../controllers/ess_controllers.dart';
import 'widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final ProfileController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(ProfileController());
  }

  @override
  Widget build(BuildContext context) {
    final session = SessionStore.instance;

    return RefreshIndicator(
      onRefresh: controller.load,
      child: Obx(() {
        if (controller.loading.value && controller.profile.isEmpty) {
          return const LoadingView(label: 'Loading profile');
        }

        final profile = controller.profile;
        final employment = Map<String, dynamic>.from(profile['employment'] as Map? ?? const {});
        final banking = Map<String, dynamic>.from(profile['banking'] as Map? ?? const {});
        final statutory = Map<String, dynamic>.from(profile['statutory'] as Map? ?? const {});
        final salary = profile['current_salary'] == null ? null : Map<String, dynamic>.from(profile['current_salary'] as Map);

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
          children: [
            if (controller.error.value != null) InlineError(message: controller.error.value!),
            AppCard(
              child: Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(color: const Color(0xFFECFDF5), borderRadius: BorderRadius.circular(16)),
                    alignment: Alignment.center,
                    child: Text(_initials(profile['full_name']?.toString() ?? session.displayName), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF047857))),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(profile['full_name']?.toString() ?? session.displayName, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
                        Text('${profile['employee_number'] ?? ''} · ${employment['job_title'] ?? ''}', style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                        Text(session.email, style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const AppSectionHeader(title: 'Employment'),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _row('Department', employment['department'] is Map ? (employment['department'] as Map)['name']?.toString() : null),
                  _row('Branch', employment['branch'] is Map ? (employment['branch'] as Map)['name']?.toString() : null),
                  _row('Grade', employment['grade'] is Map ? (employment['grade'] as Map)['name']?.toString() : null),
                  _row('Step', employment['step'] is Map ? (employment['step'] as Map)['step_number']?.toString() : null),
                  _row('Employment date', shortDate(employment['date'])),
                  _row('Status', statusLabel(employment['status']?.toString() ?? 'active')),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const AppSectionHeader(title: 'Compensation & statutory'),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _row('Basic salary', salary == null ? 'Restricted' : money(salary['basic_salary'])),
                  _row('TIN', statutory['tin']?.toString()),
                  _row('SSNIT number', statutory['ssnit_number']?.toString()),
                  _row('Pension provider', statutory['pension_provider']?.toString()),
                  _row('Tax residency', statusLabel(statutory['tax_residency']?.toString() ?? 'resident')),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const AppSectionHeader(title: 'Banking'),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _row('Bank', banking['bank_name']?.toString()),
                  _row('Account name', banking['bank_account_name']?.toString()),
                  _row('Account number', _maskAccount(banking['bank_account_number']?.toString())),
                  _row('Payment method', statusLabel(banking['payment_method']?.toString() ?? 'bank')),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AppSectionHeader(title: 'Loans', subtitle: '${controller.loans.length} record(s)'),
            if (controller.loans.isEmpty)
              const AppCard(child: EmptyView(title: 'No active loans', icon: Icons.account_balance_wallet_outlined))
            else
              ...controller.loans.map((item) {
                final loan = Map<String, dynamic>.from(item);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(loan['loan_number']?.toString() ?? 'Loan', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                              Text('${statusLabel(loan['type']?.toString() ?? '')} · monthly ${money(loan['installment_amount'])}', style: const TextStyle(fontSize: 10, color: Color(0xFF64748B))),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(money(loan['balance']), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFFB45309))),
                            Text('balance', style: const TextStyle(fontSize: 9, color: Color(0xFF94A3B8))),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
            const SizedBox(height: 16),
            AppSectionHeader(title: 'Notifications', subtitle: '${controller.notifications.length} recent'),
            if (controller.notifications.isEmpty)
              const AppCard(child: EmptyView(title: 'No notifications', icon: Icons.notifications_none_rounded))
            else
              ...controller.notifications.take(6).map((item) {
                final notification = Map<String, dynamic>.from(item);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: AppCard(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.circle, size: 8, color: Color(0xFF10B981)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(notification['title']?.toString() ?? '', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                              Text(notification['message']?.toString() ?? '', style: const TextStyle(fontSize: 10, color: Color(0xFF64748B))),
                              Text(shortDate(notification['created_at']), style: const TextStyle(fontSize: 9, color: Color(0xFF94A3B8))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                side: const BorderSide(color: Color(0xFFFECDD3)),
                backgroundColor: const Color(0xFFFFF1F2),
                foregroundColor: const Color(0xFFBE123C),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () async {
                await Get.find<AuthController>().logout();
              },
              icon: const Icon(Icons.logout_rounded, size: 18),
              label: const Text('Sign out'),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text('Acme Payroll ERP · Ghana · v1.0', style: TextStyle(fontSize: 9, color: Color(0xFF94A3B8))),
            ),
          ],
        );
      }),
    );
  }

  Widget _row(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)))),
          Flexible(child: Text(value == null || value.isEmpty ? '—' : value, textAlign: TextAlign.right, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF0F172A)))),
        ],
      ),
    );
  }

  String _maskAccount(String? account) {
    if (account == null || account.length < 4) return '—';
    return '•••• ${account.substring(account.length - 4)}';
  }

  String _initials(String name) {
    final parts = name.split(' ').where((part) => part.isNotEmpty).take(2);
    return parts.map((part) => part[0].toUpperCase()).join();
  }
}

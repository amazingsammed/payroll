import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/session_store.dart';
import '../../admin/presentation/admin_screen.dart';
import '../controllers/ess_controllers.dart';
import 'approvals_screen.dart';
import 'dashboard_screen.dart';
import 'leave_screen.dart';
import 'payslips_screen.dart';
import 'profile_screen.dart';
import 'timesheet_screen.dart';

class PayrollShell extends StatefulWidget {
  const PayrollShell({super.key});

  @override
  State<PayrollShell> createState() => _PayrollShellState();
}

class _PayrollShellState extends State<PayrollShell> {
  int _index = 0;

  late final List<_Tab> _tabs;

  @override
  void initState() {
    super.initState();
    if (!Get.isRegistered<AuthController>()) {
      Get.put(AuthController());
    }
    final session = SessionStore.instance;
    final approver = session.can('timesheet.approve') || session.can('leave.approve');
    final admin = session.can('analysis.configure') || session.can('payroll.configure') || session.can('employee.create');

    _tabs = [
      const _Tab('Home', Icons.home_outlined, Icons.home_rounded),
      const _Tab('Payslips', Icons.receipt_long_outlined, Icons.receipt_long_rounded),
      const _Tab('Leave', Icons.beach_access_outlined, Icons.beach_access_rounded),
      const _Tab('Time', Icons.schedule_outlined, Icons.schedule_rounded),
      if (approver) const _Tab('Approvals', Icons.task_alt_outlined, Icons.task_alt_rounded),
      if (admin) const _Tab('Admin', Icons.admin_panel_settings_outlined, Icons.admin_panel_settings),
      const _Tab('Profile', Icons.person_outline, Icons.person_rounded),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const DashboardScreen(),
      const PayslipsScreen(),
      const LeaveScreen(),
      const TimesheetScreen(),
      if (_tabs.any((tab) => tab.label == 'Approvals')) const ApprovalsScreen(),
      if (_tabs.any((tab) => tab.label == 'Admin')) const AdminScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_tabs[_index].label),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              tooltip: 'Notifications',
              onPressed: () {
                final profileTab = _tabs.indexWhere((tab) => tab.label == 'Profile');
                if (profileTab >= 0) setState(() => _index = profileTab);
              },
              icon: const Icon(Icons.notifications_none_rounded),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF0F172A),
              child: Text(
                _initials(SessionStore.instance.displayName),
                style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: _tabs
            .map((tab) => NavigationDestination(
                  icon: Icon(tab.icon),
                  selectedIcon: Icon(tab.selectedIcon),
                  label: tab.label,
                ))
            .toList(),
      ),
    );
  }

  String _initials(String name) {
    final parts = name.split(' ').where((part) => part.isNotEmpty).take(2);
    return parts.map((part) => part[0].toUpperCase()).join();
  }
}

class _Tab {
  const _Tab(this.label, this.icon, this.selectedIcon);

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

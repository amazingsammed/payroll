import 'package:flutter/material.dart';
import '../../../employee/presentation/employees.dart';
import 'menu_bar.dart';

List<MyTabBar> navItems = [
  MyTabBar(title: "DashBoard", icon: Icons.dashboard, page: Container()),
  MyTabBar(title: "Employees", icon: Icons.people, page: Employees()),
  MyTabBar(
    title: 'Data Entry',
    icon: Icons.document_scanner,
    children: [
      MyTabBar(title: 'Add Allowances', page: Container()),
      MyTabBar(title: "Add Deductions", page: Container()),
      MyTabBar(title: "Add Loans", page: Container()),
    ],
  ), MyTabBar(
    title: 'Time & Attendance',
    icon: Icons.timelapse,
    children: [
      MyTabBar(title: 'Attendance', page: Container()),
      MyTabBar(title: "Time Sheet", page: Container()),
    ],
  ),
  MyTabBar(
    title: 'Payroll Items',
    icon: Icons.payment,
    children: [
      MyTabBar(title: 'Salary Grade', page: Container()),
      MyTabBar(title: "Earnings and Allowances", page: Container()),
      MyTabBar(title: "Payment and Deductions", page: Container()),
      MyTabBar(title: "Inter Account Transfer", page: Container()),
    ],
  ),
  MyTabBar(
    title: 'Reports',
    icon: Icons.leaderboard,
    children: [
      MyTabBar(title: 'Salary Grade', page: Container()),
      MyTabBar(title: "Earnings and Allowances", page: Container()),
      MyTabBar(title: "Payment and Deductions", page: Container()),
      MyTabBar(title: "Inter Account Transfer", page: Container()),
    ],
  ),
  MyTabBar(
    title: 'Settings',
    icon: Icons.payment,
    children: [
      MyTabBar(title: 'Business Rules', page: Container()),
      MyTabBar(title: "Analysis Dimension", page: Container()),
      MyTabBar(title: "Analysis Code", page: Container()),
      MyTabBar(title: "Taxation", page: Container()),
    ],
  ),
];

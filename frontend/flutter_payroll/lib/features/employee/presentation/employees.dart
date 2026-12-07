

import 'package:eakac_payroll_flutter/sam_data_table.dart';
import 'package:flutter/material.dart';

import '../../../models/employee.pb.dart';

class Employees extends StatelessWidget {
  const Employees({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: SamDataTable<EmployeeP>(title: "Employees", columns: [
      SamColumn(title: "Code", value: (a)=>a.code),
      SamColumn(title: "Full Name", value: (a)=>a.firstName),
      SamColumn(title: "Grade", value: (a)=>a.code),
      SamColumn(title: "Phone", value: (a)=>a.code),
      SamColumn(title: "SSF No.", value: (a)=>a.code),
      SamColumn(title: "National ID", value: (a)=>a.code),
    ], rows: [])
    );
  }
}

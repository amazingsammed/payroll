import 'package:eakac_payroll_flutter/shared/constant/app_theme.dart';
import 'package:eakac_payroll_flutter/shared/routes/app_pages.dart';
import 'package:eakac_payroll_flutter/shared/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'features/auth/controller/authcontroller.dart';


void main() {
  Get.put(ThemeController());
  Get.put(AuthController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'EAKAC Payroll',
      theme: AppThemes.light,
     darkTheme: AppThemes.dark,
     initialRoute: Routes.home,
      getPages: AppPages.routes,
    );
  }
}



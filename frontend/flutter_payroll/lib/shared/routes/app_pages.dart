

import 'package:get/get_navigation/src/routes/get_route.dart';

import '../../features/auth/presentation/signin.dart';
import '../../features/home/presentation/home.dart';
import 'app_routes.dart';


class AppPages {
  AppPages._();
  static const initial = Routes.signin;
  static final
  routes = <GetPage>[
    GetPage(name: Routes.signin, page: () => SignInScreen()),
    GetPage(name: Routes.home, page: () => HomePage()),
    // GetPage(name: Routes.dashboard, page: () => MainDashboard()),

  ];
}

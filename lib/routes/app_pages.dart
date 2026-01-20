import 'package:get/get.dart';
import '../bindings/app_bindings.dart';
import '../pages/home_page.dart';
import '../pages/customer_page.dart';
import '../pages/password_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => HomePage(),
      binding: AppBindings(),
    ),
    GetPage(
      name: AppRoutes.customer,
      page: () => CustomerPage(),
      binding: AppBindings(),
    ),
    GetPage(
      name: AppRoutes.password,
      page: () => PasswordPage(),
    ),
  ];
}
import 'package:get/get.dart';
import '../controller/product_controller.dart';
import '../controller/cashier_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(() => ProductController());
    Get.lazyPut<CashierController>(() => CashierController());
  }
}
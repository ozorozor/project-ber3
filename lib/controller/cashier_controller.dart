import 'package:get/get.dart';
import '../model/product.dart';

class CashierController extends GetxController {
  var selectedProduct = Rx<Product?>(null);
  var quantity = 1.obs;
  var totalPrice = 0.0.obs;

  void selectProduct(Product product) {
    selectedProduct.value = product;
    calculateTotal();
  }

  void setQuantity(int qty) {
    quantity.value = qty;
    calculateTotal();
  }

  void calculateTotal() {
    if (selectedProduct.value != null) {
      totalPrice.value = selectedProduct.value!.price * quantity.value;
    }
  }

  void reset() {
    selectedProduct.value = null;
    quantity.value = 1;
    totalPrice.value = 0.0;
  }
}
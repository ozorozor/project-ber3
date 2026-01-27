import 'package:get/get.dart';
import '../model/product.dart';

class CashierController extends GetxController {
  var selectedProduct = Rx<Product?>(null);
  var quantity = 1.obs;
  var totalPrice = 0.0.obs;

  void selectProduct(Product product) {
    selectedProduct.value = product;
    quantity.value = 1;
    calculateTotal();
  }

  void setQuantity(int qty) {
    if (qty < 1) return;
    quantity.value = qty;
    calculateTotal();
  }

  // ➕ TAMBAHAN INI
  void increaseQuantity() {
    quantity.value++;
    calculateTotal();
  }

  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
      calculateTotal();
    }
  }

  void calculateTotal() {
    if (selectedProduct.value != null) {
      totalPrice.value =
          selectedProduct.value!.price * quantity.value;
    }
  }

  void reset() {
    selectedProduct.value = null;
    quantity.value = 1;
    totalPrice.value = 0.0;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/product_controller.dart';
import '../controller/cashier_controller.dart';
import '../model/product.dart';
import '../routes/app_routes.dart';

class CustomerPage extends StatelessWidget {
  final ProductController productController = Get.find();
  final CashierController cashierController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Customer Page')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() => DropdownButton<Product>(
              hint: Text('Pilih Produk'),
              value: cashierController.selectedProduct.value,
              onChanged: (Product? product) {
                if (product != null) {
                  cashierController.selectProduct(product);
                }
              },
              items: productController.products.map((Product product) {
                return DropdownMenuItem<Product>(
                  value: product,
                  child: Text(product.name),
                );
              }).toList(),
            )),
            SizedBox(height: 20),
            Obx(() => cashierController.selectedProduct.value != null
                ? Column(
                    children: [
                      Text('Harga: Rp${cashierController.selectedProduct.value!.price.toStringAsFixed(0)}'),
                      SizedBox(height: 10),
                      TextField(
                        decoration: InputDecoration(labelText: 'Jumlah'),
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          final qty = int.tryParse(value) ?? 1;
                          cashierController.setQuantity(qty);
                        },
                      ),
                      SizedBox(height: 20),
                      Obx(() => Text('Total Harga: Rp${cashierController.totalPrice.value.toStringAsFixed(0)}')),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          // Bayar dan kembali ke home
                          cashierController.reset();
                          Get.offAllNamed(AppRoutes.password); // Kembali ke password dulu
                        },
                        child: Text('Bayar'),
                      ),
                    ],
                  )
                : Container()),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Customer'),
        ],
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Get.toNamed(AppRoutes.password); // Ke password dulu
          }
        },
      ),
    );
  }
}
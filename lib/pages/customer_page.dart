import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/payment-page.dart';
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
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text('Customer'), centerTitle: true),

      /// BODY
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// PILIH PRODUK
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Obx(
                        () => DropdownButtonFormField<Product>(
                          value: cashierController.selectedProduct.value,
                          decoration: const InputDecoration(
                            labelText: 'Pilih Produk',
                            prefixIcon: Icon(Icons.shopping_bag_outlined),
                            border: OutlineInputBorder(),
                          ),
                          items: productController.products
                              .map(
                                (p) => DropdownMenuItem(
                                  value: p,
                                  child: Text(p.name),
                                ),
                              )
                              .toList(),
                          onChanged: (p) {
                            if (p != null) {
                              cashierController.selectProduct(p);
                            }
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// DETAIL PRODUK
                  Obx(() {
                    final product = cashierController.selectedProduct.value;
                    if (product == null) {
                      return const SizedBox();
                    }

                    return Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Harga: Rp${product.price.toStringAsFixed(0)}',
                              style: const TextStyle(fontSize: 16),
                            ),

                            const SizedBox(height: 20),

                            /// JUMLAH
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Jumlah'),
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.remove),
                                      onPressed:
                                          cashierController.decreaseQuantity,
                                    ),
                                    Obx(
                                      () => Text(
                                        cashierController.quantity.value
                                            .toString(),
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.add),
                                      onPressed:
                                          cashierController.increaseQuantity,
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            /// TOTAL
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Obx(
                                () => Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Total Bayar'),
                                    Text(
                                      'Rp${cashierController.totalPrice.value.toStringAsFixed(0)}',
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            /// BAYAR
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton.icon(
                                icon: const Icon(Icons.payment),
                                label: const Text('Bayar Sekarang'),
                                onPressed: () async {
                                  final result = await Get.to(
                                    () => PaymentPage(),
                                  );
                                  if (result != null) {
                                    // Handle payment result
                                    if (result == 'settlement') {
                                      Get.snackbar(
                                        'Success',
                                        'Payment completed!',
                                      );
                                      cashierController
                                          .reset(); // Reset after success
                                    } else {
                                      Get.snackbar(
                                        'Failed',
                                        'Payment failed: $result',
                                      );
                                    }
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),

      /// BOTTOM NAV
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Customer',
          ),
        ],
        onTap: (index) {
          if (index == 0) {
            Get.offAllNamed(AppRoutes.password);
          }
        },
      ),
    );
  }
}

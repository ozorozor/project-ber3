import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/product.dart';

class ProductController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RxList<Product> products = <Product>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _listenProducts();
  }

  /// 🔄 READ (Realtime)
  void _listenProducts() {
    _firestore.collection('products').snapshots().listen(
      (QuerySnapshot snapshot) {
        products.value = snapshot.docs
            .map(
              (doc) => Product.fromMap(
                doc.id,
                doc.data() as Map<String, dynamic>,
              ),
            )
            .toList();
        isLoading.value = false;
      },
      onError: (error) {
        isLoading.value = false;
        Get.snackbar(
          'Error',
          'Gagal mengambil data produk',
        );
      },
    );
  }

  /// ➕ CREATE
  Future<void> addProduct(String name, double price) async {
    try {
      await _firestore.collection('products').add({
        'name': name,
        'price': price,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal menambahkan produk',
      );
    }
  }

  /// ✏️ UPDATE
  Future<void> updateProduct(String id, String name, double price) async {
    try {
      await _firestore.collection('products').doc(id).update({
        'name': name,
        'price': price,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal mengupdate produk',
      );
    }
  }

  /// 🗑️ DELETE
  Future<void> deleteProduct(String id) async {
    try {
      await _firestore.collection('products').doc(id).delete();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal menghapus produk',
      );
    }
  }
}

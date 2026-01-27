// filepath: c:\Users\TokaiTeio\Documents\CALLTHEBACKUP\RusThingies\MobDev\project-ber3\lib\controller\PaymentControlller.dart
import 'package:flutter_application_1/Services/PaymentService.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../controller/cashier_controller.dart';  // Add this import

class PaymentController extends GetxController {
  final PaymentService _service = PaymentService();
  final CashierController cashierController = Get.find();  // Add this to access customer data

  static const String finishUrlPrefix = 'https://example.com/midtrans-finish';



  final isLoading = true.obs;
  final statusMessage = ''.obs;
  final web = Rxn<WebViewController>();

  @override
  void onInit() {
    super.onInit();
    startPayment();
  }

  void startPayment() async {
    try {
      isLoading.value = true;


      final selectedProduct = cashierController.selectedProduct.value;
      final quantity = cashierController.quantity.value;
      final grossAmount = cashierController.totalPrice.value.toInt();  // Assuming totalPrice is double; convert to int
      final firstName = 'User';
      final email = 'UserDummy@mail.com'; 

   
      final orderId = 'ORDER-${DateTime.now().millisecondsSinceEpoch}-${selectedProduct?.name ?? 'unknown'}-qty$quantity';

      final res = await _service.createTransaction(
        orderId: orderId,
        grossAmount: grossAmount,
        firstName: firstName,
        email: email,
      );

      final redirectUrl = (res['redirect_url'] ?? '').toString();
      if (redirectUrl.isEmpty)
        throw Exception('redirect_url kosong dari backend');

      final controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onNavigationRequest: (req) {
              final url = req.url;

              if (url.startsWith(finishUrlPrefix)) {
                final uri = Uri.tryParse(url);
                final status =
                    uri?.queryParameters['transaction_status'] ?? 'unknown';
                Get.back(result: status);  // Return status
                return NavigationDecision.prevent;
              }

              return NavigationDecision.navigate;
            },
          ),
        )
        ..loadRequest(Uri.parse(redirectUrl));

      web.value = controller;
    } catch (e) {
      statusMessage.value = e.toString();
      Get.snackbar('Error', e.toString());
      Get.back();
    } finally {
      isLoading.value = false;
    }
  }
}
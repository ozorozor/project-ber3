// filepath: c:\Users\TokaiTeio\Documents\CALLTHEBACKUP\RusThingies\MobDev\project-ber3\lib\pages\payment_page.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../controller/PaymentControlller.dart';

class PaymentPage extends StatelessWidget {
  final PaymentController controller = Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return WebViewWidget(controller: controller.web.value!);
      }),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);
    final args = route?.settings.arguments;

    if (args is! Map<String, dynamic> || args['redirectUrl'] == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Payment")),
        body: const Center(child: Text("Missing payment URL")),
      );
    }

    final redirectUrl = args['redirectUrl'] as String;

    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) async {
            // You can add polling or status check here
          },
        ),
      )
      ..loadRequest(Uri.parse(redirectUrl));

    return Scaffold(
      appBar: AppBar(title: const Text("Payment")),
      body: WebViewWidget(controller: controller),
    );
  }
} 
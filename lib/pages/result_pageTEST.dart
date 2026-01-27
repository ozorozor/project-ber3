import 'package:flutter/material.dart';

class PaymentResultPage extends StatelessWidget {
  const PaymentResultPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final status = args['status'] as String;

    return Scaffold(
      appBar: AppBar(title: const Text("Payment Result")),
      body: Center(
        child: Text(
          "Payment status: $status",
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

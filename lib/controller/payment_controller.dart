import 'package:flutter_application_1/services/payment_services.dart';

class PaymentController {
  final PaymentService _service = PaymentService();

  Future<Map<String, dynamic>> startPayment({
    required int amount,
    required String firstName,
    required String email,
    required String phone,
  }) async {
    return await _service.createTransaction(
      amount: amount,
      firstName: firstName,
      email: email,
      phone: phone,
    );
  }

  Future<String> checkStatus(String orderId) async {
    final data = await _service.getStatus(orderId);
    return data['status'];
  }
}

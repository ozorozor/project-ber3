import 'dart:convert';

class PaymentService {
  final String baseUrl = "https://your-backend.com/api";

  get http => null;

  Future<Map<String, dynamic>> createTransaction({
    required int amount,
    required String firstName,
    required String email,
    required String phone,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/payments/snap-token'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'amount': amount,
        'first_name': firstName,
        'email': email,
        'phone': phone,
      }),
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Failed to create transaction');
    }
  }

  Future<Map<String, dynamic>> getStatus(String orderId) async {
    final res = await http.get(Uri.parse('$baseUrl/payments/status/$orderId'));
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Failed to fetch status');
    }
  }
}

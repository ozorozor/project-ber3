class Order {
  final String orderId;
  final String status;
  final int amount;

  Order({required this.orderId, required this.status, required this.amount});

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['order_id'],
      status: json['status'],
      amount: json['amount'],
    );
  }
}

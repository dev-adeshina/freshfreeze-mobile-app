class Order {
  const Order({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.total,
    required this.currency,
  });

  final num id;
  final String orderNumber;
  final String status;
  final num total;
  final String currency;

  factory Order.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map ? json['data'] as Map<String, dynamic> : json;
    return Order(
      id: data['id'] is num ? data['id'] as num : num.tryParse('${data['id']}') ?? 0,
      orderNumber: (data['order_number'] ?? '').toString(),
      status: (data['status'] ?? '').toString(),
      total: data['total'] is num ? data['total'] as num : num.tryParse('${data['total']}') ?? 0,
      currency: (data['currency'] ?? 'NGN').toString(),
    );
  }
}

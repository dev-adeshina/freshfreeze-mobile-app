class OrderHistoryEntry {
  const OrderHistoryEntry({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.total,
  });

  final String id;
  final String orderNumber;
  final String status;
  final num total;

  factory OrderHistoryEntry.fromJson(Map<String, dynamic> json) {
    return OrderHistoryEntry(
      id: (json['id'] ?? '').toString(),
      orderNumber: (json['order_number'] ?? '').toString(),
      status: (json['status'] ?? '').toString(),
      total: json['total'] is num ? json['total'] as num : num.tryParse('${json['total']}') ?? 0,
    );
  }
}

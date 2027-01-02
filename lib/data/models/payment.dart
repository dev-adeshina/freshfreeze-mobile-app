enum PaymentStatus { pending, processing, successful, failed, unknown }

class Payment {
  const Payment({
    required this.id,
    required this.orderId,
    required this.method,
    required this.status,
    this.instructions,
    this.redirectUrl,
  });

  final String id;
  final String orderId;
  final String method;
  final PaymentStatus status;
  final String? instructions;
  final String? redirectUrl;

  factory Payment.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map ? json['data'] as Map<String, dynamic> : json;
    final statusRaw = (data['status'] ?? 'pending').toString();
    final status = switch (statusRaw) {
      'successful' || 'success' => PaymentStatus.successful,
      'failed' || 'error' => PaymentStatus.failed,
      'processing' => PaymentStatus.processing,
      'pending' => PaymentStatus.pending,
      _ => PaymentStatus.unknown,
    };
    return Payment(
      id: (data['id'] ?? '').toString(),
      orderId: (data['order_id'] ?? '').toString(),
      method: (data['method'] ?? '').toString(),
      status: status,
      instructions: data['instructions']?.toString(),
      redirectUrl: data['redirect_url']?.toString(),
    );
  }
}

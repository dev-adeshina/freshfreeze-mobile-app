class CartSummary {
  const CartSummary({
    required this.subtotal,
    required this.discount,
    required this.total,
    required this.currency,
    required this.canCheckout,
    this.hasIssues = false,
  });

  final num subtotal;
  final num discount;
  final num total;
  final String currency;
  final bool canCheckout;
  final bool hasIssues;

  factory CartSummary.fromJson(Map<String, dynamic> json) {
    return CartSummary(
      subtotal: _num(json['subtotal']),
      discount: _num(json['discount']),
      total: _num(json['total']),
      currency: (json['currency'] ?? 'NGN').toString(),
      canCheckout: json['can_checkout'] == true,
      hasIssues: json['has_issues'] == true,
    );
  }

  static num _num(dynamic v) {
    if (v is num) return v;
    return num.tryParse(v?.toString() ?? '') ?? 0;
  }
}

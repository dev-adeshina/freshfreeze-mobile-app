class DeliveryQuote {
  const DeliveryQuote({required this.fee, required this.windows, required this.zoneId});

  final num fee;
  final List<String> windows;
  final String zoneId;

  factory DeliveryQuote.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map ? json['data'] as Map<String, dynamic> : json;
    final windowsRaw = data['windows'] ?? data['delivery_windows'] ?? [];
    return DeliveryQuote(
      fee: _num(data['fee'] ?? data['delivery_fee']),
      windows: windowsRaw is List ? windowsRaw.map((e) => e.toString()).toList() : const [],
      zoneId: (data['zone_id'] ?? data['delivery_zone_id'] ?? '').toString(),
    );
  }

  static num _num(dynamic v) => v is num ? v : (num.tryParse(v?.toString() ?? '') ?? 0);
}

class TrackingEntry {
  const TrackingEntry({
    required this.status,
    required this.label,
    this.timestamp,
  });

  final String status;
  final String label;
  final String? timestamp;

  factory TrackingEntry.fromJson(Map<String, dynamic> json) {
    return TrackingEntry(
      status: (json['status'] ?? '').toString(),
      label: (json['label'] ?? json['title'] ?? json['message'] ?? '').toString(),
      timestamp: json['timestamp']?.toString() ?? json['created_at']?.toString(),
    );
  }
}

class Rider {
  const Rider({this.name, this.phone, this.whatsappUrl});

  final String? name;
  final String? phone;
  final String? whatsappUrl;

  factory Rider.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map ? json['data'] as Map<String, dynamic> : json;
    return Rider(
      name: data['name']?.toString(),
      phone: data['phone']?.toString(),
      whatsappUrl: data['whatsapp_url']?.toString() ?? data['whatsapp']?.toString(),
    );
  }
}

class OrderTracking {
  const OrderTracking({
    required this.status,
    required this.timeline,
    this.estimatedDeliveryAt,
    this.rider,
  });

  final String status;
  final List<TrackingEntry> timeline;
  final String? estimatedDeliveryAt;
  final Rider? rider;

  factory OrderTracking.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map ? json['data'] as Map<String, dynamic> : json;
    final timelineRaw = data['timeline'] ?? data['status_history'] ?? data['status_timeline'] ?? [];
    final timeline = timelineRaw is List
        ? timelineRaw.whereType<Map<String, dynamic>>().map(TrackingEntry.fromJson).toList()
        : const <TrackingEntry>[];
    final riderRaw = data['rider'] ?? data['delivery_rider'];
    final rider = riderRaw is Map<String, dynamic> ? Rider.fromJson(riderRaw) : null;
    return OrderTracking(
      status: (data['status'] ?? '').toString(),
      timeline: timeline,
      estimatedDeliveryAt: data['estimated_delivery_at']?.toString(),
      rider: rider,
    );
  }
}

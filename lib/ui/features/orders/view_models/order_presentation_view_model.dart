enum OrderStatus { pending, processing, shipped, delivered, cancelled }

class TimelineEntry {
  const TimelineEntry({
    required this.title,
    required this.description,
    required this.isCompleted,
  });

  final String title;
  final String description;
  final bool isCompleted;
}

class OrderPresentation {
  const OrderPresentation({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.statusLabel,
    required this.timeline,
    this.eta,
    this.riderName,
    this.canCancel = false,
  });

  final String id;
  final String orderNumber;
  final OrderStatus status;
  final String statusLabel;
  final List<TimelineEntry> timeline;
  final String? eta;
  final String? riderName;
  final bool canCancel;
}

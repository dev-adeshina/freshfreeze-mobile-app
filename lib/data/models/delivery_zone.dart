class DeliveryZone {
  const DeliveryZone({
    required this.id,
    required this.name,
    this.windows = const [],
  });

  final String id;
  final String name;
  final List<String> windows;

  factory DeliveryZone.fromJson(Map<String, dynamic> json) {
    final windowsRaw = json['delivery_windows'] ?? json['windows'] ?? [];
    final windows = windowsRaw is List
        ? windowsRaw.map((e) => e.toString()).toList()
        : const <String>[];
    return DeliveryZone(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      windows: windows,
    );
  }
}

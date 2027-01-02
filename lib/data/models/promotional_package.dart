class PromotionalPackage {
  const PromotionalPackage({
    required this.id,
    required this.name,
    required this.contents,
    this.price,
    this.isPubliclyAvailable = false,
    this.isAvailable = false,
    this.issues = const [],
  });

  final String id;
  final String name;
  final List<String> contents;
  final num? price;
  final bool isPubliclyAvailable;
  final bool isAvailable;
  final List<String> issues;

  factory PromotionalPackage.fromJson(Map<String, dynamic> json) {
    final contentsRaw = json['contents'] ?? json['included_products'] ?? [];
    final contents = contentsRaw is List
        ? contentsRaw.map((e) => e.toString()).toList()
        : const <String>[];
    final issuesRaw = json['issues'] ?? [];
    final issues = issuesRaw is List
        ? issuesRaw.map((e) => e.toString()).toList()
        : const <String>[];
    return PromotionalPackage(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      contents: contents,
      price: json['price'] is num ? json['price'] as num : num.tryParse('${json['price']}'),
      isPubliclyAvailable: json['is_publicly_available'] == true,
      isAvailable: json['is_available'] == true,
      issues: issues,
    );
  }
}

class ProductVariation {
  const ProductVariation({
    required this.id,
    required this.name,
    required this.saleUnit,
    this.saleUnitLabel,
    required this.minQuantity,
    required this.maxQuantity,
    required this.stepQuantity,
    required this.price,
    this.available = true,
  });

  final String id;
  final String name;
  final String saleUnit;
  final String? saleUnitLabel;
  final num minQuantity;
  final num maxQuantity;
  final num stepQuantity;
  final num price;
  final bool available;

  factory ProductVariation.fromJson(Map<String, dynamic> json) {
    return ProductVariation(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      saleUnit: (json['sale_unit'] ?? '').toString(),
      saleUnitLabel: json['sale_unit_label']?.toString(),
      minQuantity: _num(json['min_quantity']),
      maxQuantity: _num(json['max_quantity']),
      stepQuantity: _num(json['step_quantity']),
      price: _num(json['price']),
      available: json['available'] == null ? true : (json['available'] == true),
    );
  }

  static num _num(dynamic v) {
    if (v is num) return v;
    return num.tryParse(v?.toString() ?? '') ?? 0;
  }
}

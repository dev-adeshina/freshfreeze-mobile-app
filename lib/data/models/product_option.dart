/// A selectable pack size for a specific product variation.
///
/// Pack sizes belong to a variation; pricing rules are not modeled here.
class PackSize {
  const PackSize({
    required this.id,
    required this.label,
    this.available = true,
  });

  /// Stable identifier/value for this pack size within its variation.
  final String id;

  /// Display label shown to users (for example, "500g").
  final String label;

  /// Whether this pack size can be selected.
  final bool available;
}

/// A selectable product variation.
///
/// A variation may expose zero or more pack sizes. Actual product
/// configurations are supplied by approved data, not invented here.
class ProductVariation {
  const ProductVariation({
    required this.id,
    required this.name,
    this.packSizes = const <PackSize>[],
    this.available = true,
  });

  /// Stable identifier for this variation.
  final String id;

  /// Display name shown to users.
  final String name;

  /// Pack sizes belonging to this variation.
  final List<PackSize> packSizes;

  /// Whether this variation can be selected.
  final bool available;
}

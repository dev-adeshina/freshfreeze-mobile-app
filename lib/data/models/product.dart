import 'package:freshfreeze/data/models/product_option.dart';

/// Shared product model used by Home, Catalogue, and Product Details.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.detail,
    required this.category,
    required this.price,
    required this.available,
    this.variations = const <ProductVariation>[],
  });

  final String id;
  final String name;
  final String detail;
  final String category;
  final String price;
  final bool available;

  /// Approved/configured variations for this product. Empty when the product
  /// has no configured variations.
  final List<ProductVariation> variations;
}

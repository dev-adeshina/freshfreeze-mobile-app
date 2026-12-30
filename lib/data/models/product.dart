/// Shared product model used by Home, Catalogue, and Product Details.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.detail,
    required this.category,
    required this.price,
    required this.available,
  });

  final String id;
  final String name;
  final String detail;
  final String category;
  final String price;
  final bool available;
}

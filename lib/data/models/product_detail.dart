import 'product_variation.dart';

class ProductDetail {
  const ProductDetail({
    required this.id,
    required this.name,
    this.description,
    this.slug,
    this.imageUrl,
    required this.variations,
  });

  final String id;
  final String name;
  final String? description;
  final String? slug;
  final String? imageUrl;
  final List<ProductVariation> variations;

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    final variationsRaw = json['variations'] ?? json['product_variations'] ?? [];
    final variations = variationsRaw is List
        ? variationsRaw
            .whereType<Map<String, dynamic>>()
            .map(ProductVariation.fromJson)
            .toList()
        : const <ProductVariation>[];
    return ProductDetail(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      description: json['description']?.toString(),
      slug: json['slug']?.toString(),
      imageUrl: json['image_url']?.toString() ?? json['image']?.toString(),
      variations: variations,
    );
  }
}

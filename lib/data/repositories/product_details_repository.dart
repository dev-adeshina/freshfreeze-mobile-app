import '../api/product_api.dart';
import '../models/product_detail.dart';

class ProductDetailsRepository {
  ProductDetailsRepository(this._api);

  final ProductApi _api;

  Future<ProductDetail?> fetchProduct(String idOrSlug) async {
    try {
      final raw = await _api.fetchProduct(idOrSlug);
      final data = raw['data'] is Map ? raw['data'] as Map<String, dynamic> : raw;
      return ProductDetail.fromJson(data);
    } on Exception {
      return null;
    }
  }
}

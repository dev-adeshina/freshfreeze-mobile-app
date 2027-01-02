import 'api_client.dart';

class CartApi {
  CartApi(this._client);

  final ApiClient _client;

  Future<Map<String, dynamic>> fetchCart() async =>
      await _client.get('customer/cart') as Map<String, dynamic>;

  Future<Map<String, dynamic>> addProduct({
    required String productVariationId,
    required num quantity,
  }) async {
    if (quantity <= 0) {
      throw ArgumentError('quantity must be positive');
    }
    return await _client.post('customer/cart/items', body: {
      'product_variation_id': productVariationId,
      'quantity': quantity,
    }) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateProduct({
    required String cartItemId,
    required num quantity,
  }) async {
    if (quantity <= 0) {
      throw ArgumentError('quantity must be positive');
    }
    return await _client.put('customer/cart/items/$cartItemId', body: {
      'quantity': quantity,
    }) as Map<String, dynamic>;
  }

  Future<void> deleteProduct(String cartItemId) async {
    await _client.delete('customer/cart/items/$cartItemId');
  }

  Future<Map<String, dynamic>> addPackage({
    required String packageId,
    required int packageQuantity,
  }) async {
    if (packageQuantity < 1 || packageQuantity > 1000) {
      throw ArgumentError('package_quantity must be 1..1000');
    }
    return await _client.post('customer/cart/packages', body: {
      'package_id': packageId,
      'package_quantity': packageQuantity,
    }) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updatePackage({
    required String cartPackageItemId,
    required int packageQuantity,
  }) async {
    if (packageQuantity < 1 || packageQuantity > 1000) {
      throw ArgumentError('package_quantity must be 1..1000');
    }
    return await _client.put('customer/cart/packages/$cartPackageItemId', body: {
      'package_quantity': packageQuantity,
    }) as Map<String, dynamic>;
  }

  Future<void> deletePackage(String cartPackageItemId) async {
    await _client.delete('customer/cart/packages/$cartPackageItemId');
  }

  Future<Map<String, dynamic>> validateCart() async =>
      await _client.post('customer/cart/validate') as Map<String, dynamic>;
}

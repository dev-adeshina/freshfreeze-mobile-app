import '../api/cart_api.dart';
import '../models/cart_summary.dart';

class CartRepository {
  CartRepository(this._api);

  final CartApi _api;

  Future<Map<String, dynamic>> fetchCart() async => _api.fetchCart();

  Future<Map<String, dynamic>> addProduct({
    required String productVariationId,
    required num quantity,
  }) =>
      _api.addProduct(productVariationId: productVariationId, quantity: quantity);

  Future<Map<String, dynamic>> updateProduct({
    required String cartItemId,
    required num quantity,
  }) =>
      _api.updateProduct(cartItemId: cartItemId, quantity: quantity);

  Future<void> deleteProduct(String cartItemId) => _api.deleteProduct(cartItemId);

  Future<Map<String, dynamic>> addPackage({
    required String packageId,
    required int packageQuantity,
  }) =>
      _api.addPackage(packageId: packageId, packageQuantity: packageQuantity);

  Future<Map<String, dynamic>> updatePackage({
    required String cartPackageItemId,
    required int packageQuantity,
  }) =>
      _api.updatePackage(cartPackageItemId: cartPackageItemId, packageQuantity: packageQuantity);

  Future<void> deletePackage(String cartPackageItemId) => _api.deletePackage(cartPackageItemId);

  Future<CartSummary> validateCart() async {
    final result = await _api.validateCart();
    final data = result['data'] is Map ? result['data'] as Map<String, dynamic> : result;
    return CartSummary.fromJson(data);
  }
}

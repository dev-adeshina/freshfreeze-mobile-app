import 'api_client.dart';

class PackageApi {
  PackageApi(this._client);

  final ApiClient _client;

  Future<List<dynamic>> fetchPackages() async {
    final result = await _client.get('packages');
    if (result is List) return result;
    if (result is Map && result['data'] is List) return result['data'] as List;
    return const [];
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
}

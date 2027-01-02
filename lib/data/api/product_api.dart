import 'api_client.dart';

class ProductApi {
  ProductApi(this._client);

  final ApiClient _client;

  Future<Map<String, dynamic>> fetchProduct(String idOrSlug) async =>
      await _client.get('products/$idOrSlug') as Map<String, dynamic>;

  Future<Map<String, dynamic>> checkAvailability(List<String> variationIds) async {
    if (variationIds.isEmpty) return const {};
    if (variationIds.length > 50) {
      throw ArgumentError('variation_ids exceeds 50');
    }
    return await _client.get(
      'inventory/availability',
      query: {'variation_ids': variationIds.join(',')},
    ) as Map<String, dynamic>;
  }
}

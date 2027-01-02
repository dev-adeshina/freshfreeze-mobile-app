import 'api_client.dart';

class CatalogueApi {
  CatalogueApi(this._client);

  final ApiClient _client;

  Future<List<dynamic>> fetchCategories() async {
    final result = await _client.get('categories');
    if (result is List) return result;
    if (result is Map && result['data'] is List) return result['data'] as List;
    return const [];
  }

  Future<Map<String, dynamic>> fetchProducts({
    String? query,
    String? category,
    int perPage = 20,
    int page = 1,
  }) async {
    final params = <String, String>{
      'per_page': perPage.toString(),
      'page': page.toString(),
    };
    if (query != null && query.isNotEmpty) params['q'] = query;
    if (category != null && category.isNotEmpty) params['category'] = category;
    final result = await _client.get('products', query: params);
    if (result is Map<String, dynamic>) return result;
    if (result is List) return {'data': result};
    return const {'data': []};
  }
}

import '../api/catalogue_api.dart';
import '../models/category.dart';

class CatalogueRepository {
  CatalogueRepository(this._api);

  final CatalogueApi _api;

  Future<List<Category>> categories() async {
    final raw = await _api.fetchCategories();
    return raw
        .whereType<Map<String, dynamic>>()
        .map(Category.fromJson)
        .toList();
  }

  Future<List<Map<String, dynamic>>> products({
    String? query,
    String? category,
    int perPage = 20,
    int page = 1,
  }) async {
    final result = await _api.fetchProducts(
      query: query,
      category: category,
      perPage: perPage,
      page: page,
    );
    final data = result['data'];
    if (data is List) {
      return data.whereType<Map<String, dynamic>>().toList();
    }
    return const [];
  }
}

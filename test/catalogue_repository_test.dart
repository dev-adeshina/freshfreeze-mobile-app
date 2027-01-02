import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/catalogue_api.dart';
import 'package:freshfreeze/data/repositories/catalogue_repository.dart';

void main() {
  test('fetches categories from API', () async {
    final api = CatalogueApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('[{"id":1,"name":"Beef"}]', 200)),
    ));
    final repo = CatalogueRepository(api);
    final cats = await repo.categories();
    expect(cats.length, 1);
    expect(cats.first.name, 'Beef');
  });

  test('passes q/category/per_page/page query params', () async {
    late Uri seen;
    final api = CatalogueApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        seen = req.url;
        return http.Response('{"data":[{"id":1,"name":"P"}]}', 200);
      }),
    ));
    final repo = CatalogueRepository(api);
    await repo.products(query: 'beef', category: 'Beef', perPage: 10, page: 2);
    expect(seen.queryParameters['q'], 'beef');
    expect(seen.queryParameters['category'], 'Beef');
    expect(seen.queryParameters['per_page'], '10');
    expect(seen.queryParameters['page'], '2');
  });

  test('returns empty list on empty data', () async {
    final api = CatalogueApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('{"data":[]}', 200)),
    ));
    final repo = CatalogueRepository(api);
    final products = await repo.products();
    expect(products, isEmpty);
  });
}

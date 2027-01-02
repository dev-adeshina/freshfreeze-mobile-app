import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/product_api.dart';
import 'package:freshfreeze/data/repositories/product_details_repository.dart';

void main() {
  test('AC-001 resolves product by id', () async {
    final api = ProductApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response(
        '{"data":{"id":42,"name":"Beef","variations":[{"id":7,"name":"1kg","sale_unit":"kg","min_quantity":1,"max_quantity":10,"step_quantity":1,"price":1000,"available":true}]}}',
        200,
      )),
    ));
    final repo = ProductDetailsRepository(api);
    final product = await repo.fetchProduct('42');
    expect(product, isNotNull);
    expect(product!.id, '42');
    expect(product.variations.length, 1);
    expect(product.variations.first.id, '7');
    expect(product.variations.first.saleUnit, 'kg');
  });

  test('AC-005 missing product returns null', () async {
    final api = ProductApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('{"message":"not found"}', 404)),
    ));
    final repo = ProductDetailsRepository(api);
    final product = await repo.fetchProduct('999');
    expect(product, isNull);
  });

  test('AC-002 variation quantity constraints mapped', () async {
    final api = ProductApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response(
        '{"data":{"id":1,"name":"P","variations":[{"id":2,"name":"v","sale_unit":"piece","min_quantity":2,"max_quantity":5,"step_quantity":1,"price":500}]}}',
        200,
      )),
    ));
    final repo = ProductDetailsRepository(api);
    final product = await repo.fetchProduct('1');
    final v = product!.variations.first;
    expect(v.minQuantity, 2);
    expect(v.maxQuantity, 5);
    expect(v.stepQuantity, 1);
    expect(v.price, 500);
  });
}

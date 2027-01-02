import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/cart_api.dart';
import 'package:freshfreeze/data/models/cart_summary.dart';

void main() {
  test('AC-001 restores cart from backend', () async {
    final api = CartApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        expect(req.url.path, endsWith('/customer/cart'));
        return http.Response('{"subtotal":100,"discount":0,"total":100,"currency":"NGN","can_checkout":true}', 200);
      }),
    ));
    final cart = await api.fetchCart();
    expect(cart['total'], 100);
  });

  test('AC-002 product/package routes and IDs distinct', () async {
    late Uri last;
    late String method;
    final api = CartApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        last = req.url;
        method = req.method;
        return http.Response('{}', 200);
      }),
    ));
    await api.addProduct(productVariationId: 'var1', quantity: 2);
    expect(method, 'POST');
    expect(last.path, endsWith('/customer/cart/items'));
    expect(last.path, isNot(contains('packages')));
    await api.updateProduct(cartItemId: 'ci1', quantity: 3);
    expect(last.path, endsWith('/customer/cart/items/ci1'));
    await api.addPackage(packageId: 'p1', packageQuantity: 2);
    expect(last.path, endsWith('/customer/cart/packages'));
    await api.updatePackage(cartPackageItemId: 'cp1', packageQuantity: 2);
    expect(last.path, endsWith('/customer/cart/packages/cp1'));
  });

  test('AC-004 validation returns can_checkout', () async {
    final api = CartApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response(
        '{"data":{"subtotal":0,"discount":0,"total":0,"currency":"NGN","can_checkout":false,"has_issues":true}}',
        200,
      )),
    ));
    final summary = await api.validateCart().then((r) => CartSummary.fromJson(
      r['data'] is Map ? r['data'] as Map<String, dynamic> : r,
    ));
    expect(summary.canCheckout, isFalse);
    expect(summary.hasIssues, isTrue);
  });

  test('quantity and package bounds enforced', () async {
    final api = CartApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('{}', 200)),
    ));
    expect(() => api.addProduct(productVariationId: 'v', quantity: 0), throwsArgumentError);
    expect(() => api.addPackage(packageId: 'p', packageQuantity: 0), throwsArgumentError);
    expect(() => api.addPackage(packageId: 'p', packageQuantity: 1001), throwsArgumentError);
  });
}

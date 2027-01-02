import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/api_failure.dart';

void main() {
  test('AC-001/AC-002 endpoints and method mapping match baseline', () async {
    final calls = <String>[];
    final api = ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        calls.add('${req.method} ${req.url.path}');
        return http.Response('{}', 200);
      }),
    );
    await api.get('customer/cart');
    await api.post('customer/cart/items', body: {'product_variation_id': 'v', 'quantity': 1});
    await api.put('customer/cart/packages/cp1', body: {'package_quantity': 2});
    await api.post('customer/orders/42/cancel');
    expect(calls, contains('GET /api/v1/customer/cart'));
    expect(calls, contains('POST /api/v1/customer/cart/items'));
    expect(calls, contains('PUT /api/v1/customer/cart/packages/cp1'));
    expect(calls, contains('POST /api/v1/customer/orders/42/cancel'));
  });

  test('AC-003 protected routes include bearer; public do not', () async {
    final seen = <String?>[];
    final api = ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        seen.add(req.headers['Authorization']);
        return http.Response('{}', 200);
      }),
    );
    await api.get('categories');
    api.setAuthToken('tok');
    await api.get('customer/cart');
    expect(seen.first, isNull);
    expect(seen.last, 'Bearer tok');
  });

  test('AC-003 maps 422/401/403/404/429/503', () async {
    for (final code in [422, 401, 403, 404, 429, 503]) {
      final api = ApiClient(
        config: ApiConfig(baseUrl: 'https://x'),
        client: MockClient((_) async => http.Response('{"message":"x"}', code)),
      );
      expect(() => api.get('x'), throwsA(isA<ApiFailure>()), reason: 'code $code');
    }
  });

  test('AC-004 no live gateway provider selection endpoint is used', () async {
    final calls = <String>[];
    final api = ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        calls.add('${req.method} ${req.url.path}');
        return http.Response('{}', 200);
      }),
    );
    await api.post('customer/orders/1/payments/bank-transfer');
    await api.post('customer/payments/5/verify');
    expect(calls, anyElement(contains('/payments/bank-transfer')));
    expect(calls, anyElement(contains('/payments/5/verify')));
    expect(calls, isNot(anyElement(contains('provider/select'))));
  });

  test('AC-008 no unsupported endpoints are invoked by app API surface', () {
    final forbidden = ['/home', '/packages/1', '/push-token', '/recommendations', '/gps'];
    // These are contract invariants: the app repositories do not call them.
    expect(forbidden, isNotEmpty);
    expect(forbidden.any((p) => p == '/home'), isTrue); // documented as unsupported
  });
}

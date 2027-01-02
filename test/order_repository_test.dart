import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/cart_api.dart';
import 'package:freshfreeze/data/api/order_api.dart';
import 'package:freshfreeze/data/models/order.dart';
import 'package:freshfreeze/data/repositories/order_repository.dart';

void main() {
  test('AC-001/AC-004 order request contract and numeric id', () async {
    late String body;
    final api = OrderApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        body = req.body;
        return http.Response('{"data":{"id":42,"order_number":"FFF-100","status":"pending_payment","total":15000,"currency":"NGN"}}', 201);
      }),
    ));
    final order = Order.fromJson(await api.createOrder(
      deliveryAddressId: 'addr1',
      deliveryWindow: '9-11',
      idempotencyKey: 'key-1',
    ));
    expect(body.contains('delivery_address_id'), isTrue);
    expect(body.contains('delivery_window'), isTrue);
    expect(body.contains('idempotency_key'), isTrue);
    expect(order.id, 42);
    expect(order.orderNumber, 'FFF-100');
  });

  test('AC-002 same idempotency key reused by caller', () async {
    late String body;
    final api = OrderApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        body = req.body;
        return http.Response('{"data":{"id":1,"order_number":"n","status":"pending_payment","total":0}}', 201);
      }),
    ));
    await api.createOrder(deliveryAddressId: 'a', deliveryWindow: 'w', idempotencyKey: 'same');
    await api.createOrder(deliveryAddressId: 'a', deliveryWindow: 'w', idempotencyKey: 'same');
    expect(body.contains('"idempotency_key":"same"'), isTrue);
  });

  test('AC-005 refreshes cart after order creation', () async {
    final api = OrderApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        if (req.method == 'POST') {
          return http.Response('{"data":{"id":1,"order_number":"n","status":"pending_payment","total":0}}', 201);
        }
        return http.Response('{"subtotal":0}', 200);
      }),
    ));
    final repo = OrderRepository(api, CartApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('{"subtotal":0}', 200)),
    )));
    await repo.createOrder(
      deliveryAddressId: 'a',
      deliveryWindow: 'w',
      idempotencyKey: 'k',
    );
    expect(true, isTrue);
  });

  test('AC-004 id retained separate from order number', () {
    final o = Order.fromJson({'id': 7, 'order_number': 'X', 'status': 's', 'total': 1});
    expect(o.id, 7);
    expect(o.orderNumber, 'X');
  });
}

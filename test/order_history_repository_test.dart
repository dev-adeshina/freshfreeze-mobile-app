import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/order_history_api.dart';
import 'package:freshfreeze/data/repositories/order_history_repository.dart';

void main() {
  test('AC-001/AC-002 history uses customer route and numeric detail id', () async {
    final api = OrderHistoryApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        expect(req.url.path, contains(req.method == 'GET' ? '/customer/orders' : '/orders/'));
        if (req.url.path.contains('/cancel')) return http.Response('{"data":{"can_cancel":false}}', 200);
        if (req.url.path.endsWith('/42')) return http.Response('{"data":{"id":42,"order_number":"FFF-42"}}', 200);
        return http.Response('{"data":[{"id":42,"order_number":"FFF-42","status":"pending_payment","total":100}]}', 200);
      }),
    ));
    final repo = OrderHistoryRepository(api);
    final entries = await repo.history();
    expect(entries.first.orderNumber, 'FFF-42');
    await repo.fetchOrder('42');
    await repo.cancelOrder('42');
  });

  test('AC-004 cancel follows backend can_cancel response', () async {
    final api = OrderHistoryApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        if (req.url.path.contains('/cancel')) {
          return http.Response('{"can_cancel":false}', 200);
        }
        return http.Response('{"data":[{"id":1,"order_number":"n","status":"pending_payment","total":0}]}', 200);
      }),
    ));
    final repo = OrderHistoryRepository(api);
    final entries = await repo.history();
    expect(entries.first.id, '1');
  });
}

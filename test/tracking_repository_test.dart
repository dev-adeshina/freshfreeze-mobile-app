import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/tracking_api.dart';
import 'package:freshfreeze/data/repositories/tracking_repository.dart';

void main() {
  test('AC-001/AC-003 timeline, eta, rider from backend; no GPS', () async {
    final api = TrackingApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        expect(req.url.path, endsWith('/customer/orders/42/tracking'));
        return http.Response(
          '{"data":{"status":"dispatched","timeline":[{"status":"picked","label":"Rider picked","timestamp":"2027-01-01T10:00:00Z"}],"estimated_delivery_at":"2027-01-01T18:00:00Z","rider":{"name":"Ada","phone":"123","whatsapp_url":"https://wa.me/123"}}}',
          200,
        );
      }),
    ));
    final tracking = await TrackingRepository(api).tracking('42');
    expect(tracking.status, 'dispatched');
    expect(tracking.timeline.first.label, 'Rider picked');
    expect(tracking.estimatedDeliveryAt, '2027-01-01T18:00:00Z');
    expect(tracking.rider?.name, 'Ada');
    expect(tracking.rider?.whatsappUrl, 'https://wa.me/123');
  });

  test('AC-004 absent eta/rider handled', () async {
    final api = TrackingApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('{"data":{"status":"pending_payment","timeline":[]}}', 200)),
    ));
    final tracking = await TrackingRepository(api).tracking('1');
    expect(tracking.estimatedDeliveryAt, isNull);
    expect(tracking.rider, isNull);
    expect(tracking.timeline, isEmpty);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/payment_api.dart';
import 'package:freshfreeze/data/models/payment.dart';
import 'package:freshfreeze/data/repositories/payment_repository.dart';

void main() {
  test('AC-002/005 status follows API and redirect only supplied', () async {
    final api = PaymentApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        expect(req.url.path, contains('/payments/5'));
        return http.Response('{"data":{"id":5,"order_id":42,"method":"paystack","status":"successful","instructions":"pay","redirect_url":"https://example.com/pay"}}', 200);
      }),
    ));
    final repo = PaymentRepository(api);
    final payment = await repo.fetchPayment('5');
    expect(payment.status, PaymentStatus.successful);
    expect(payment.redirectUrl, 'https://example.com/pay');
  });

  test('AC-003 bank reference uses payment resource and 120 bound', () async {
    final api = PaymentApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        expect(req.url.path, contains('/payments/5/reference'));
        return http.Response('{}', 200);
      }),
    ));
    final repo = PaymentRepository(api);
    await repo.submitReference(paymentId: '5', customerReference: 'REF123');
    final longRef = 'x' * 121;
    expect(() => repo.submitReference(paymentId: '5', customerReference: longRef), throwsArgumentError);
  });

  test('AC-004 verify is server-side endpoint', () async {
    final api = PaymentApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        expect(req.method, 'POST');
        expect(req.url.path, contains('/payments/5/verify'));
        return http.Response('{"data":{"id":5,"status":"failed"}}', 200);
      }),
    ));
    final repo = PaymentRepository(api);
    final p = await repo.verifyPayment('5');
    expect(p.status, PaymentStatus.failed);
  });
}

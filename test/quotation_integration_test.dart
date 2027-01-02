import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/quotation_api.dart';
import 'package:freshfreeze/data/repositories/quotation_repository.dart';

void main() {
  test('AC-001/AC-003 create sends only subject and request_details', () async {
    late String body;
    final api = QuotationApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        body = req.body;
        return http.Response('{"data":{"id":1,"subject":"S","request_details":"D","status":"pending"}}', 201);
      }),
    ));
    final repo = QuotationRepository(api);
    final q = await repo.create(subject: 'Subject', requestDetails: 'Details here');
    expect(body.contains('customer_name'), isFalse);
    expect(body.contains('phone'), isFalse);
    expect(body.contains('email'), isFalse);
    expect(q.status, 'pending');
  });

  test('AC-002 length constraints enforced', () async {
    final api = QuotationApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('{}', 200)),
    ));
    expect(() => api.createQuotation(subject: 'ab', requestDetails: '0123456789'), throwsArgumentError);
    expect(() => api.createQuotation(subject: 'S', requestDetails: 'short'), throwsArgumentError);
    expect(() => api.createQuotation(subject: 'Sub', requestDetails: '0123456789'), returnsNormally);
  });

  test('AC-004 history status/review notes from backend', () async {
    final repo = QuotationRepository(QuotationApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response(
        '{"data":[{"id":1,"subject":"S","request_details":"D","status":"declined","review_notes":"No"}]}',
        200,
      )),
    )));
    final qs = await repo.quotations();
    expect(qs.first.status, 'declined');
    expect(qs.first.reviewNotes, 'No');
  });
}

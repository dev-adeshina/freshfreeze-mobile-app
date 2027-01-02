import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/notification_api.dart';
import 'package:freshfreeze/data/repositories/notification_repository.dart';

void main() {
  test('AC-001/AC-002 list and mark read by UUID', () async {
    late String lastPath;
    final api = NotificationApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        lastPath = req.url.path;
        if (req.method == 'POST') return http.Response('{"data":{"id":"u1","title":"Hi","message":"M","read_at":"2027-01-01T10:00:00Z"}}', 200);
        return http.Response('{"data":[{"id":"u1","title":"Hi","message":"M"}]}', 200);
      }),
    ));
    final repo = NotificationRepository(api);
    final list = await repo.notifications();
    expect(list.first.title, 'Hi');
    expect(list.first.isRead, isFalse);
    final read = await repo.markRead('u1');
    expect(lastPath, endsWith('/customer/notifications/u1/read'));
    expect(read.isRead, isTrue);
  });

  test('AC-004 failed read surfaces API failure', () async {
    final api = NotificationApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('{"message":"not found"}', 404)),
    ));
    expect(() => api.markRead('missing'), throwsA(isA<Exception>()));
  });
}

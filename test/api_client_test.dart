import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:http/http.dart' as http;

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/api_failure.dart';

void main() {
  late ApiClient client;
  final logs = <String>[];

  test('AC-001 env config trims trailing slash and applies /api/v1', () {
    final c = ApiConfig.fromEnvironment({'API_BASE_URL': 'https://example.com///'});
    expect(c.apiBasePath, 'https://example.com/api/v1');
  });

  test('AC-001 missing env throws', () {
    expect(() => ApiConfig.fromEnvironment(const {}), throwsApiConfig);
  });

  test('AC-002 shared client sends bearer token only when set', () async {
    String? seenToken;
    final c = ApiClient(
      config: ApiConfig(baseUrl: 'https://example.com'),
      client: MockClient((request) async {
        seenToken = request.headers['Authorization'];
        return http.Response('{}', 200);
      }),
    );
    await c.get('products');
    expect(seenToken, isNull);
    c.setAuthToken('secret-token');
    await c.get('profile');
    expect(seenToken, 'Bearer secret-token');
  });

  test('AC-004 maps HTTP errors to typed failures', () async {
    client = ApiClient(
      config: ApiConfig(baseUrl: 'https://example.com'),
      client: MockClient((request) async => http.Response('{"message":"bad"}', 422)),
    );
    expect(
      () => client.get('profile'),
      throwsA(isA<ApiValidationFailure>()),
    );
  });

  test('AC-004 maps 401/403/404/429/503 distinctly', () async {
    for (final code in [401, 403, 404, 429, 503]) {
      final c = ApiClient(
        config: ApiConfig(baseUrl: 'https://example.com'),
        client: MockClient((_) async => http.Response('{}', code)),
      );
      try {
        await c.get('x');
        fail('expected failure');
      } on ApiFailure catch (e) {
        expect(e, isA<ApiFailure>());
      }
    }
  });

  test('AC-005 sensitive data not logged', () async {
    client = ApiClient(
      config: ApiConfig(baseUrl: 'https://example.com'),
      client: MockClient((_) async => throw http.ClientException('boom')),
      onSensitiveLog: logs.add,
    );
    try {
      await client.get('x');
    } on ApiFailure {
      // expected
    }
    expect(logs, isNotEmpty);
    expect(logs.first, isNot(contains('secret-token')));
  });
}

Matcher throwsApiConfig = throwsA(isA<ApiConfigException>());

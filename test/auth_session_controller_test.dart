import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/auth_api.dart';
import 'package:freshfreeze/data/auth/secure_token_store.dart';
import 'package:freshfreeze/ui/features/auth/view_models/auth_session_controller.dart';

AuthSessionController _controller(http.Client client, InMemorySecureTokenStore store) =>
    AuthSessionController(api: AuthApi(ApiClient(config: ApiConfig(baseUrl: 'https://x'), client: client)), tokenStore: store);

void main() {
  test('AC-001 only successful verification authenticates', () async {
    final store = InMemorySecureTokenStore();
    final c = _controller(MockClient((req) async {
      if (req.url.path.endsWith('/otp/verify')) {
        return http.Response('{"token":"abc"}', 200);
      }
      if (req.url.path.endsWith('/otp/request')) {
        return http.Response('{}', 200);
      }
      return http.Response('{}', 422);
    }), store);
    await c.requestOtp('08000000000');
    expect(c.otpSent, isTrue);
    await c.verifyOtp('08000000000', '123456');
    expect(c.status, AuthSessionStatus.authenticated);
    expect(await store.read(), 'abc');
  });

  test('AC-001 failed verification does not authenticate', () async {
    final store = InMemorySecureTokenStore();
    final c = _controller(MockClient((req) async {
      if (req.url.path.endsWith('/otp/verify')) {
        return http.Response('{"message":"Invalid code"}', 422);
      }
      return http.Response('{}', 200);
    }), store);
    await c.requestOtp('08000000000');
    await c.verifyOtp('08000000000', '000000');
    expect(c.status, AuthSessionStatus.failure);
    expect(await store.read(), isNull);
  });

  test('AC-002 token never logged and stored securely', () async {
    final logs = <String>[];
    final store = InMemorySecureTokenStore();
    final c = AuthSessionController(
      api: AuthApi(ApiClient(
        config: ApiConfig(baseUrl: 'https://x'),
        client: MockClient((req) async => http.Response('{"token":"supersecret"}', 200)),
        onSensitiveLog: logs.add,
      )),
      tokenStore: store,
    );
    await c.verifyOtp('08000000000', '123456');
    expect(await store.read(), 'supersecret');
    expect(logs, isEmpty);
  });

  test('AC-003 restore validates with me', () async {
    final store = InMemorySecureTokenStore();
    await store.write('tok');
    final c = _controller(MockClient((req) async {
      if (req.url.path.endsWith('/auth/customer/me')) {
        return http.Response('{"id":1,"name":"Alice"}', 200);
      }
      return http.Response('{}', 200);
    }), store);
    await c.restoreSession();
    expect(c.status, AuthSessionStatus.authenticated);
    expect(c.user?['name'], 'Alice');
  });

  test('AC-003 invalid stored session is cleared', () async {
    final store = InMemorySecureTokenStore();
    await store.write('bad');
    final c = _controller(MockClient((req) async {
      if (req.url.path.endsWith('/auth/customer/me')) {
        return http.Response('{"message":"unauthorized"}', 401);
      }
      return http.Response('{}', 200);
    }), store);
    await c.restoreSession();
    expect(c.status, AuthSessionStatus.unauthenticated);
    expect(await store.read(), isNull);
  });

  test('AC-004 logout clears local and secure token', () async {
    final store = InMemorySecureTokenStore();
    await store.write('tok');
    final c = _controller(MockClient((req) async {
      if (req.url.path.endsWith('/logout')) return http.Response('{}', 204);
      return http.Response('{"id":1}', 200);
    }), store);
    await c.restoreSession();
    await c.signOut();
    expect(c.status, AuthSessionStatus.unauthenticated);
    expect(await store.read(), isNull);
  });

  test('AC-005 throttling handled', () async {
    final c = _controller(MockClient((req) async => http.Response('{"message":"Too many"}', 429)), InMemorySecureTokenStore());
    await c.requestOtp('08000000000');
    expect(c.status, AuthSessionStatus.failure);
    expect(c.errorMessage, contains('Too many'));
  });
}

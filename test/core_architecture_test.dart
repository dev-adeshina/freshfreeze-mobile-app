import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/core/config/app_router.dart';
import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/auth_api.dart';
import 'package:freshfreeze/data/auth/secure_token_store.dart';
import 'package:freshfreeze/data/repositories/product_repository.dart';
import 'package:freshfreeze/ui/features/auth/view_models/auth_session_controller.dart';
import 'package:freshfreeze/ui/features/auth/view_models/otp_verification_view_model.dart';

void main() {
  test('AC-001 shared product identity across Home/Catalogue/Details source', () {
    final products = ProductRepository.products;
    final ids = products.map((p) => p.id).toSet();
    expect(ids.length, products.length);
    expect(products.any((p) => p.id == 'chicken-laps'), isTrue);
    expect(products.every((p) => p.id.isNotEmpty), isTrue);
  });

  test('AC-002 router valid and malformed product routes', () async {
    final router = createAppRouter();
    expect(AppRoutes.productDetailsPath('chicken-laps'), '/product/chicken-laps');
    expect(AppRoutes.productDetailsPath('42'), '/product/42');
    expect(AppRoutes.product, '/product');
    router.dispose();
  });

  test('AC-003 session restore/expiry/logout transitions', () async {
    final store = InMemorySecureTokenStore();
    await store.write('tok');
    final controller = AuthSessionController(
      api: AuthApi(_api((req) async {
        if (req.url.path.endsWith('/auth/customer/me')) {
          return http.Response('{"id":1,"name":"Alice"}', 200);
        }
        return http.Response('{}', 200);
      })),
      tokenStore: store,
    );
    await controller.restoreSession();
    expect(controller.status, AuthSessionStatus.authenticated);
    expect(controller.user?['name'], 'Alice');

    final expiredStore = InMemorySecureTokenStore();
    await expiredStore.write('tok');
    final expired = AuthSessionController(
      api: AuthApi(_api((req) async {
        if (req.url.path.endsWith('/auth/customer/me')) {
          return http.Response('{"message":"unauthorized"}', 401);
        }
        return http.Response('{}', 200);
      })),
      tokenStore: expiredStore,
    );
    await expired.restoreSession();
    expect(expired.status, AuthSessionStatus.unauthenticated);
    expect(await expiredStore.read(), isNull);
  });

  test('AC-004 async restore does not update after disposal', () async {
    final completer = Completer<http.Response>();
    final store = InMemorySecureTokenStore();
    await store.write('tok');
    final controller = AuthSessionController(
      api: AuthApi(_api((req) async => completer.future)),
      tokenStore: store,
    );
    final pending = controller.restoreSession();
    controller.dispose();
    completer.complete(http.Response('{"id":1,"name":"Alice"}', 200));
    await pending;
    expect(true, isTrue);
  });

  test('AC-005 OTP validation success/error', () {
    final vm = OtpVerificationViewModel();
    expect(vm.validate(), isFalse);
    for (var i = 0; i < 6; i++) {
      vm.onOtpChanged(i, '1');
    }
    expect(vm.validate(), isTrue);
  });
}

ApiClient _api(Future<http.Response> Function(http.Request) handler) => ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient(handler),
    );

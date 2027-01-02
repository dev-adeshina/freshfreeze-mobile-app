import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/package_api.dart';
import 'package:freshfreeze/data/repositories/package_repository.dart';

void main() {
  test('AC-001 packages load from API', () async {
    final api = PackageApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response(
        '[{"id":1,"name":"Pack","contents":["A"],"is_publicly_available":true,"is_available":false}]',
        200,
      )),
    ));
    final repo = PackageRepository(api);
    final pkgs = await repo.packages();
    expect(pkgs.length, 1);
    expect(pkgs.first.isPubliclyAvailable, isTrue);
    expect(pkgs.first.isAvailable, isFalse);
  });

  test('AC-003 availability flags not conflated', () async {
    final api = PackageApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response(
        '[{"id":1,"name":"Pack","contents":[],"is_publicly_available":false,"is_available":true}]',
        200,
      )),
    ));
    final repo = PackageRepository(api);
    final pkgs = await repo.packages();
    expect(pkgs.first.isPubliclyAvailable, isFalse);
    expect(pkgs.first.isAvailable, isTrue);
  });

  test('AC-004 package mutations use package-specific routes', () async {
    late Uri addUri;
    final client = MockClient((req) async {
      if (req.method == 'POST') {
        addUri = req.url;
        return http.Response('{}', 201);
      }
      if (req.method == 'PUT') {
        return http.Response('{}', 200);
      }
      if (req.method == 'DELETE') {
        return http.Response('', 204);
      }
      return http.Response('[]', 200);
    });
    final api = PackageApi(ApiClient(config: ApiConfig(baseUrl: 'https://x'), client: client));
    await api.addPackage(packageId: 'p1', packageQuantity: 2);
    expect(addUri.path, endsWith('/customer/cart/packages'));
    await api.updatePackage(cartPackageItemId: 'cp1', packageQuantity: 3);
    await api.deletePackage('cp1');
  });

  test('package_quantity bounds enforced', () async {
    final api = PackageApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('{}', 200)),
    ));
    expect(() => api.addPackage(packageId: 'p', packageQuantity: 0), throwsArgumentError);
    expect(() => api.addPackage(packageId: 'p', packageQuantity: 1001), throwsArgumentError);
  });
}

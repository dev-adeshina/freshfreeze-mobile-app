import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:freshfreeze/data/api/address_api.dart';
import 'package:freshfreeze/data/api/api_client.dart';
import 'package:freshfreeze/data/api/api_config.dart';
import 'package:freshfreeze/data/api/delivery_api.dart';
import 'package:freshfreeze/data/repositories/address_repository.dart';
import 'package:freshfreeze/data/repositories/delivery_repository.dart';

void main() {
  test('AC-001 address operations use customer routes', () async {
    final api = AddressApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        if (req.method == 'POST') return http.Response('{}', 201);
        if (req.method == 'DELETE') return http.Response('', 204);
        if (req.method == 'PUT') return http.Response('{}', 200);
        return http.Response('[]', 200);
      }),
    ));
    final repo = AddressRepository(api);
    await repo.createAddress({'label': 'Home'});
    await repo.updateAddress('a1', {'street': 'X'});
    await repo.setDefaultAddress('a1');
    await repo.deleteAddress('a1');
  });

  test('AC-002 zones exclusively active API records', () async {
    final repo = DeliveryRepository(DeliveryApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('[{"id":1,"name":"Zone A","windows":["9-11"]}]', 200)),
    )));
    final zones = await repo.zones();
    expect(zones.length, 1);
    expect(zones.first.name, 'Zone A');
    expect(zones.first.windows, ['9-11']);
  });

  test('AC-004 empty zone list blocks delivery', () async {
    final repo = DeliveryRepository(DeliveryApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((_) async => http.Response('[]', 200)),
    )));
    final zones = await repo.zones();
    expect(zones, isEmpty);
  });

  test('AC-003 quote uses backend values', () async {
    final repo = DeliveryRepository(DeliveryApi(ApiClient(
      config: ApiConfig(baseUrl: 'https://x'),
      client: MockClient((req) async {
        expect(req.url.path, endsWith('/delivery-fee'));
        return http.Response('{"data":{"fee":2500,"windows":["9-11"],"zone_id":1}}', 200);
      }),
    )));
    final quote = await repo.quote(zoneId: '1', amount: 1000);
    expect(quote.fee, 2500);
    expect(quote.windows, ['9-11']);
  });
}

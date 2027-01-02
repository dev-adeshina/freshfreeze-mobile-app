import '../api/delivery_api.dart';
import '../models/delivery_quote.dart';
import '../models/delivery_zone.dart';

class DeliveryRepository {
  DeliveryRepository(this._api);

  final DeliveryApi _api;

  Future<List<DeliveryZone>> zones() async {
    final raw = await _api.fetchZones();
    return raw.whereType<Map<String, dynamic>>().map(DeliveryZone.fromJson).toList();
  }

  Future<DeliveryQuote> quote({required String zoneId, required num amount}) async {
    final result = await _api.quoteDelivery(zoneId: zoneId, amount: amount);
    final data = result['data'] is Map ? result['data'] as Map<String, dynamic> : result;
    return DeliveryQuote.fromJson(data);
  }
}

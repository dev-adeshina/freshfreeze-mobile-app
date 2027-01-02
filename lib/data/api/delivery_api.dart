import 'api_client.dart';

class DeliveryApi {
  DeliveryApi(this._client);

  final ApiClient _client;

  Future<List<dynamic>> fetchZones() async {
    final result = await _client.get('delivery-zones');
    if (result is List) return result;
    if (result is Map && result['data'] is List) return result['data'] as List;
    return const [];
  }

  Future<Map<String, dynamic>> quoteDelivery({
    required String zoneId,
    required num amount,
  }) async =>
      await _client.post('delivery-fee', body: {
        'delivery_zone_id': zoneId,
        'amount': amount,
      }) as Map<String, dynamic>;
}

import 'api_client.dart';

class TrackingApi {
  TrackingApi(this._client);

  final ApiClient _client;

  Future<Map<String, dynamic>> fetchTracking(String numericOrderId) async =>
      await _client.get('customer/orders/$numericOrderId/tracking') as Map<String, dynamic>;
}

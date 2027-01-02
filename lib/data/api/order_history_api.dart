import 'api_client.dart';

class OrderHistoryApi {
  OrderHistoryApi(this._client);

  final ApiClient _client;

  Future<Map<String, dynamic>> fetchOrders() async =>
      await _client.get('customer/orders') as Map<String, dynamic>;

  Future<Map<String, dynamic>> fetchOrder(String numericId) async =>
      await _client.get('customer/orders/$numericId') as Map<String, dynamic>;

  Future<Map<String, dynamic>> cancelOrder(String numericId) async =>
      await _client.post('customer/orders/$numericId/cancel') as Map<String, dynamic>;
}

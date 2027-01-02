import 'api_client.dart';

class OrderApi {
  OrderApi(this._client);

  final ApiClient _client;

  Future<Map<String, dynamic>> createOrder({
    required String deliveryAddressId,
    required String deliveryWindow,
    required String idempotencyKey,
    String? paymentMethod,
  }) async {
    return await _client.post('customer/orders', body: {
      'delivery_address_id': deliveryAddressId,
      'delivery_window': deliveryWindow,
      'idempotency_key': idempotencyKey,
      if (paymentMethod != null) 'payment_method': paymentMethod,
    }) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> fetchOrder(String id) async =>
      await _client.get('customer/orders/$id') as Map<String, dynamic>;
}

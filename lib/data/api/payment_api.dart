import 'api_client.dart';

class PaymentApi {
  PaymentApi(this._client);

  final ApiClient _client;

  /// Bank transfer initiation (backend resolves the active gateway).
  Future<Map<String, dynamic>> initiateBankTransfer({
    required String orderId,
  }) async =>
      await _client.post('customer/orders/$orderId/payments/bank-transfer') as Map<String, dynamic>;

  Future<Map<String, dynamic>> initiatePaystack({
    required String orderId,
  }) async =>
      await _client.post('customer/orders/$orderId/payments/paystack') as Map<String, dynamic>;

  Future<Map<String, dynamic>> initiateFlutterwave({
    required String orderId,
  }) async =>
      await _client.post('customer/orders/$orderId/payments/flutterwave') as Map<String, dynamic>;

  Future<Map<String, dynamic>> fetchPayment(String paymentId) async =>
      await _client.get('customer/payments/$paymentId') as Map<String, dynamic>;

  Future<Map<String, dynamic>> verifyPayment(String paymentId) async =>
      await _client.post('customer/payments/$paymentId/verify') as Map<String, dynamic>;

  Future<Map<String, dynamic>> submitReference({
    required String paymentId,
    required String customerReference,
  }) async {
    if (customerReference.length > 120) {
      throw ArgumentError('customer_reference must be at most 120 characters');
    }
    return await _client.post('customer/payments/$paymentId/reference', body: {
      'customer_reference': customerReference,
    }) as Map<String, dynamic>;
  }
}

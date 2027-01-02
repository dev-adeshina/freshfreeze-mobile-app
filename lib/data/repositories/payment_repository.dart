import '../api/payment_api.dart';
import '../models/payment.dart';

class PaymentRepository {
  PaymentRepository(this._api);

  final PaymentApi _api;

  Future<Payment> fetchPayment(String paymentId) async {
    final result = await _api.fetchPayment(paymentId);
    final data = result['data'] is Map ? result['data'] as Map<String, dynamic> : result;
    return Payment.fromJson(data);
  }

  Future<Payment> verifyPayment(String paymentId) async {
    final result = await _api.verifyPayment(paymentId);
    final data = result['data'] is Map ? result['data'] as Map<String, dynamic> : result;
    return Payment.fromJson(data);
  }

  Future<Map<String, dynamic>> submitReference({
    required String paymentId,
    required String customerReference,
  }) =>
      _api.submitReference(paymentId: paymentId, customerReference: customerReference);
}

import '../api/tracking_api.dart';
import '../models/order_tracking.dart';

class TrackingRepository {
  TrackingRepository(this._api);

  final TrackingApi _api;

  Future<OrderTracking> tracking(String numericOrderId) async {
    final result = await _api.fetchTracking(numericOrderId);
    final data = result['data'] is Map ? result['data'] as Map<String, dynamic> : result;
    return OrderTracking.fromJson(data);
  }
}

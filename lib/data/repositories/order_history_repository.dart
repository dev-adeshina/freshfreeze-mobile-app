import '../api/order_history_api.dart';
import '../models/order_history_entry.dart';

class OrderHistoryRepository {
  OrderHistoryRepository(this._api);

  final OrderHistoryApi _api;

  Future<List<OrderHistoryEntry>> history() async {
    final result = await _api.fetchOrders();
    final data = result['data'] is List ? result['data'] as List : const [];
    return data.whereType<Map<String, dynamic>>().map(OrderHistoryEntry.fromJson).toList();
  }

  Future<Map<String, dynamic>> fetchOrder(String numericId) => _api.fetchOrder(numericId);

  Future<Map<String, dynamic>> cancelOrder(String numericId) => _api.cancelOrder(numericId);
}

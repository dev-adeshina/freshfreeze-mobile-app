import '../api/order_api.dart';
import '../api/cart_api.dart';
import '../models/order.dart';

class OrderRepository {
  OrderRepository(this._orders, this._cart);

  final OrderApi _orders;
  final CartApi _cart;

  Future<Order> createOrder({
    required String deliveryAddressId,
    required String deliveryWindow,
    required String idempotencyKey,
    String? paymentMethod,
  }) async {
    final result = await _orders.createOrder(
      deliveryAddressId: deliveryAddressId,
      deliveryWindow: deliveryWindow,
      idempotencyKey: idempotencyKey,
      paymentMethod: paymentMethod,
    );
    final data = result['data'] is Map ? result['data'] as Map<String, dynamic> : result;
    final order = Order.fromJson(data);
    await _cart.fetchCart();
    return order;
  }
}

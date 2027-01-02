import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/features/orders/view_models/order_presentation_view_model.dart';

void main() {
  test('AC-001 id and order number separate', () {
    const o = OrderPresentation(
      id: 'internal-1',
      orderNumber: 'FFF-100',
      status: OrderStatus.processing,
      statusLabel: 'Processing',
      timeline: [],
    );
    expect(o.id, 'internal-1');
    expect(o.orderNumber, 'FFF-100');
  });

  test('AC-002 timeline uses supplied entries only', () {
    const o = OrderPresentation(
      id: 'i',
      orderNumber: 'n',
      status: OrderStatus.delivered,
      statusLabel: 'Delivered',
      timeline: [TimelineEntry(title: 'Placed', description: 'Placed', isCompleted: true)],
    );
    expect(o.timeline.length, 1);
    expect(o.timeline.first.title, 'Placed');
  });

  test('AC-003 optional eta/rider hidden when absent', () {
    const o = OrderPresentation(
      id: 'i',
      orderNumber: 'n',
      status: OrderStatus.processing,
      statusLabel: 'Processing',
      timeline: [],
    );
    expect(o.eta, isNull);
    expect(o.riderName, isNull);
  });

  test('AC-004 cancellation gated by eligibility', () {
    const noCancel = OrderPresentation(
      id: 'i',
      orderNumber: 'n',
      status: OrderStatus.processing,
      statusLabel: 'Processing',
      timeline: [],
    );
    expect(noCancel.canCancel, isFalse);
    const yesCancel = OrderPresentation(
      id: 'i',
      orderNumber: 'n',
      status: OrderStatus.processing,
      statusLabel: 'Processing',
      timeline: [],
      canCancel: true,
    );
    expect(yesCancel.canCancel, isTrue);
  });
}

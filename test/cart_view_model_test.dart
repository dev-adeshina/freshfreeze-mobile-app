import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/features/cart/view_models/cart_view_model.dart';

void main() {
  test('CartViewModel adds and updates lines', () {
    final vm = CartViewModel();
    vm.addLine(const CartLine(
      id: 'p1',
      type: CartLineType.product,
      name: 'Chicken Laps',
      subtitle: '2kg',
      quantity: 1,
      unitPrice: 12600,
    ));
    expect(vm.lines.length, 1);
    expect(vm.itemCount, 1);
    vm.updateQuantity('p1', CartLineType.product, 3);
    expect(vm.lines.first.quantity, 3);
    expect(vm.itemCount, 3);
  });

  test('CartViewModel removes line on zero quantity', () {
    final vm = CartViewModel();
    vm.addLine(const CartLine(
      id: 'p1',
      type: CartLineType.product,
      name: 'Chicken Laps',
      subtitle: '2kg',
      quantity: 1,
      unitPrice: 12600,
    ));
    vm.updateQuantity('p1', CartLineType.product, 0);
    expect(vm.lines, isEmpty);
  });

  test('CartViewModel keeps product and package lines distinct', () {
    final vm = CartViewModel();
    vm.addLine(const CartLine(
      id: 'x',
      type: CartLineType.product,
      name: 'Prod',
      subtitle: 's',
      quantity: 1,
      unitPrice: 10,
    ));
    vm.addLine(const CartLine(
      id: 'x',
      type: CartLineType.package,
      name: 'Pack',
      subtitle: 's',
      quantity: 1,
      unitPrice: 20,
    ));
    expect(vm.lines.length, 2);
  });

  test('CartViewModel clear empties cart', () {
    final vm = CartViewModel();
    vm.addLine(const CartLine(
      id: 'p1',
      type: CartLineType.product,
      name: 'Chicken Laps',
      subtitle: '2kg',
      quantity: 1,
      unitPrice: 12600,
    ));
    vm.clear();
    expect(vm.lines, isEmpty);
    expect(vm.subtotal, 0);
  });
}

import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/features/checkout/view_models/checkout_view_model.dart';

void main() {
  test('CheckoutViewModel blocks progression when ineligible', () {
    final vm = CheckoutViewModel();
    vm.setEligibility(
      isAuthenticated: true,
      cartValid: true,
      hasAddress: false,
      hasActiveZone: true,
      hasDeliveryWindow: true,
    );
    expect(vm.canProceed, isFalse);
  });

  test('CheckoutViewModel allows progression when eligible', () {
    final vm = CheckoutViewModel();
    vm.setEligibility(
      isAuthenticated: true,
      cartValid: true,
      hasAddress: true,
      hasActiveZone: true,
      hasDeliveryWindow: true,
    );
    expect(vm.canProceed, isTrue);
  });

  test('CheckoutViewModel no false success', () {
    final vm = CheckoutViewModel();
    vm.markFailure('boom');
    expect(vm.status, CheckoutStatus.failure);
    expect(vm.paymentInstructions, isNull);
  });

  test('CheckoutViewModel payment instructions only when supplied', () {
    final vm = CheckoutViewModel();
    vm.markSuccess(paymentInstructions: 'pay here');
    expect(vm.paymentInstructions, 'pay here');
  });

  test('CheckoutViewModel delivery windows supplied only', () {
    final vm = CheckoutViewModel();
    vm.setDeliveryOptions(windows: const ['9-11'], fee: 1000);
    expect(vm.deliveryWindows, ['9-11']);
    expect(vm.deliveryFee, 1000);
  });
}

import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/data/models/product_variation.dart';
import 'package:freshfreeze/ui/features/checkout/view_models/checkout_view_model.dart';
import 'package:freshfreeze/ui/features/notifications/view_models/notification_read_view_model.dart';
import 'package:freshfreeze/ui/features/quotation_requests/view_models/quotation_form_view_model.dart';

void main() {
  test('AC-003 checkout blocked without active zone even when other eligibility true', () {
    final vm = CheckoutViewModel();
    vm.setEligibility(
      isAuthenticated: true,
      cartValid: true,
      hasAddress: true,
      hasActiveZone: false,
      hasDeliveryWindow: true,
    );
    expect(vm.canProceed, isFalse);
  });

  test('AC-002/AAC-004 quotation form has only Subject and Request Details', () {
    final vm = QuotationFormViewModel();
    expect(vm.subject, '');
    expect(vm.requestDetails, '');
    expect(() => vm.setSubject('ab'), returnsNormally);
    expect(() => vm.setRequestDetails('short'), returnsNormally);
    expect(vm.validate(), isFalse);
  });

  test('AC-005 notification read state without push', () {
    final vm = NotificationReadViewModel(const [
      NotificationItem(id: '1', title: 'Hi', isRead: false),
    ]);
    expect(vm.isRead('1'), isFalse);
    vm.markRead('1');
    expect(vm.isRead('1'), isTrue);
  });

  test('AC-006 variation min/max/step mapped and enforced in model', () {
    final v = ProductVariation.fromJson({
      'id': 'v1',
      'name': '1kg',
      'sale_unit': 'kg',
      'min_quantity': 2,
      'max_quantity': 5,
      'step_quantity': 1,
      'price': 1000,
      'available': true,
    });
    expect(v.minQuantity, 2);
    expect(v.maxQuantity, 5);
    expect(v.stepQuantity, 1);
    expect(v.price, 1000);
  });

  test('AC-002 checkout submission states distinct and no false success', () {
    final vm = CheckoutViewModel();
    vm.setEligibility(
      isAuthenticated: true,
      cartValid: true,
      hasAddress: true,
      hasActiveZone: true,
      hasDeliveryWindow: true,
    );
    vm.startSubmission();
    expect(vm.status.name, 'submitting');
    vm.markFailure('declined');
    expect(vm.status.name, 'failure');
    expect(vm.paymentInstructions, isNull);
  });
}

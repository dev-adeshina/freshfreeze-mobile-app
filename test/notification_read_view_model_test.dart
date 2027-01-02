import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/features/notifications/view_models/notification_read_view_model.dart';
import 'package:freshfreeze/ui/features/quotation_requests/view_models/quotation_form_view_model.dart';

void main() {
  test('AC-001 notification read state updates predictably', () {
    final vm = NotificationReadViewModel(const [
      NotificationItem(id: '1', title: 'Hi', isRead: false),
      NotificationItem(id: '2', title: 'Hi2', isRead: true),
    ]);
    expect(vm.isRead('1'), isFalse);
    vm.markRead('1');
    expect(vm.isRead('1'), isTrue);
    vm.markRead('2');
    expect(vm.isRead('2'), isTrue);
  });

  test('AC-002 quotation limits', () {
    final vm = QuotationFormViewModel();
    vm.setSubject('ab');
    vm.setRequestDetails('a');
    expect(vm.validate(), isFalse);
    vm.setSubject('abc');
    vm.setRequestDetails('0123456789');
    expect(vm.validate(), isTrue);
  });

  test('AC-003 invalid input cannot submit', () {
    final vm = QuotationFormViewModel();
    vm.setSubject('x');
    vm.setRequestDetails('short');
    expect(vm.canSubmit, isFalse);
  });
}

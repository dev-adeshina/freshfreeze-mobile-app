import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/features/profile/view_models/profile_form_view_model.dart';

void main() {
  test('ProfileFormViewModel phone read-only concept', () {
    final vm = ProfileFormViewModel(phone: '+2348000000000');
    expect(vm.phone, '+2348000000000');
  });

  test('ProfileFormViewModel validates name required', () {
    final vm = ProfileFormViewModel(phone: 'p');
    expect(vm.validate(), isFalse);
    vm.setName('Alice');
    expect(vm.validate(), isTrue);
  });

  test('AddressFormViewModel empty zones blocks', () {
    final vm = AddressFormViewModel();
    vm.setZoneOptions(const []);
    vm.setLabel('Home');
    vm.setStreet('1 Main St');
    vm.setCity('Lagos');
    vm.setState('Lagos');
    expect(vm.deliveryAvailable, isFalse);
    expect(vm.validate(), isFalse);
  });

  test('AddressFormViewModel accepts supplied zone', () {
    final vm = AddressFormViewModel();
    vm.setZoneOptions(const ['zone-1']);
    vm.setLabel('Home');
    vm.setStreet('1 Main St');
    vm.setCity('Lagos');
    vm.setState('Lagos');
    vm.setDeliveryZone('zone-1');
    expect(vm.validate(), isTrue);
  });
}

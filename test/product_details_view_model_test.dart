import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/features/product_details/view_models/product_details_view_model.dart';

void main() {
  group('ProductDetailsViewModel', () {
    test('starts with default weight 1kg and quantity 1', () {
      final vm = ProductDetailsViewModel();
      expect(vm.selectedWeight, '1kg');
      expect(vm.quantity, 1);
      expect(vm.canDecrease, isFalse);
      vm.dispose();
    });

    test('weightOptions contains the approved options', () {
      expect(ProductDetailsViewModel.weightOptions, ['1kg', '2kg', '5kg', '10kg']);
    });

    test('selectWeight updates selected weight', () {
      final vm = ProductDetailsViewModel();
      vm.selectWeight('5kg');
      expect(vm.selectedWeight, '5kg');
      vm.dispose();
    });

    test('selectWeight preserves quantity across option change', () {
      final vm = ProductDetailsViewModel();
      vm.increaseQuantity();
      vm.increaseQuantity();
      expect(vm.quantity, 3);
      vm.selectWeight('2kg');
      expect(vm.selectedWeight, '2kg');
      expect(vm.quantity, 3);
      vm.dispose();
    });

    test('selectWeight ignores duplicate selection', () {
      final vm = ProductDetailsViewModel();
      vm.selectWeight('1kg');
      expect(vm.selectedWeight, '1kg');
      vm.dispose();
    });

    test('selectWeight ignores invalid option', () {
      final vm = ProductDetailsViewModel();
      vm.selectWeight('3kg');
      expect(vm.selectedWeight, '1kg');
      vm.dispose();
    });

    test('increaseQuantity increments quantity', () {
      final vm = ProductDetailsViewModel();
      vm.increaseQuantity();
      expect(vm.quantity, 2);
      vm.dispose();
    });

    test('decreaseQuantity decrements quantity', () {
      final vm = ProductDetailsViewModel();
      vm.increaseQuantity();
      vm.increaseQuantity();
      vm.decreaseQuantity();
      expect(vm.quantity, 2);
      vm.dispose();
    });

    test('decreaseQuantity does not go below 1', () {
      final vm = ProductDetailsViewModel();
      vm.decreaseQuantity();
      expect(vm.quantity, 1);
      vm.dispose();
    });

    test('canDecrease is true when quantity > 1', () {
      final vm = ProductDetailsViewModel();
      expect(vm.canDecrease, isFalse);
      vm.increaseQuantity();
      expect(vm.canDecrease, isTrue);
      vm.dispose();
    });
  });
}

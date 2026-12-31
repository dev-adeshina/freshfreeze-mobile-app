import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/data/models/product_option.dart';
import 'package:freshfreeze/ui/features/product_details/view_models/product_details_view_model.dart';

// Illustrative test fixtures only; not approved FreshFreeze offerings.
List<ProductVariation> _illustrativeVariations() => const <ProductVariation>[
  ProductVariation(
    id: 'var-whole',
    name: 'Whole Chicken',
    packSizes: <PackSize>[
      PackSize(id: 'pack-whole-500', label: '500g'),
      PackSize(id: 'pack-whole-1kg', label: '1kg'),
      PackSize(id: 'pack-whole-unavailable', label: '2kg', available: false),
    ],
  ),
  ProductVariation(
    id: 'var-laps',
    name: 'Chicken Laps',
    packSizes: <PackSize>[
      PackSize(id: 'pack-laps-1kg', label: '1kg'),
      PackSize(id: 'pack-laps-2kg', label: '2kg'),
    ],
  ),
  ProductVariation(
    id: 'var-wings',
    name: 'Chicken Wings',
    packSizes: <PackSize>[],
  ),
  ProductVariation(
    id: 'var-unavailable',
    name: 'Unavailable Variation',
    available: false,
    packSizes: <PackSize>[PackSize(id: 'pack-unavailable', label: '1kg')],
  ),
];

void main() {
  group('ProductDetailsViewModel', () {
    test('no variations: no selections and quantity starts at 1', () {
      final vm = ProductDetailsViewModel();
      expect(vm.variations, isEmpty);
      expect(vm.selectedVariation, isNull);
      expect(vm.selectedPackSize, isNull);
      expect(vm.availablePackSizes, isEmpty);
      expect(vm.quantity, 1);
      expect(vm.canDecrease, isFalse);
      vm.dispose();
    });

    test('does not invent a default variation or pack size', () {
      final vm = ProductDetailsViewModel(variations: _illustrativeVariations());
      expect(vm.selectedVariation, isNull);
      expect(vm.selectedPackSize, isNull);
      expect(vm.availablePackSizes, isEmpty);
      vm.dispose();
    });

    test(
      'selectVariation updates selected variation and exposes its pack sizes',
      () {
        final vm = ProductDetailsViewModel(
          variations: _illustrativeVariations(),
        );
        vm.selectVariation('var-whole');

        expect(vm.selectedVariation?.id, 'var-whole');
        expect(vm.selectedPackSize, isNull);
        expect(vm.availablePackSizes.map((p) => p.id).toList(), [
          'pack-whole-500',
          'pack-whole-1kg',
          'pack-whole-unavailable',
        ]);
        vm.dispose();
      },
    );

    test('selectPackSize updates selected pack size for current variation', () {
      final vm = ProductDetailsViewModel(variations: _illustrativeVariations());
      vm.selectVariation('var-whole');
      vm.selectPackSize('pack-whole-1kg');

      expect(vm.selectedPackSize?.id, 'pack-whole-1kg');
      expect(vm.selectedPackSize?.label, '1kg');
      vm.dispose();
    });

    test('switching variation updates pack sizes and clears prior pack size while preserving quantity', () {
      final vm = ProductDetailsViewModel(variations: _illustrativeVariations());
      vm.selectVariation('var-whole');
      vm.selectPackSize('pack-whole-500');
      vm.increaseQuantity();
      vm.increaseQuantity();
      expect(vm.quantity, 3);

      vm.selectVariation('var-laps');

      expect(vm.selectedVariation?.id, 'var-laps');
      expect(vm.selectedPackSize, isNull);
      expect(vm.availablePackSizes.map((p) => p.id).toList(), [
        'pack-laps-1kg',
        'pack-laps-2kg',
      ]);
      expect(vm.quantity, 3);

      vm.selectPackSize('pack-laps-2kg');
      expect(vm.selectedPackSize?.id, 'pack-laps-2kg');
      expect(vm.quantity, 3);
      vm.dispose();
    });

    test('rejects invalid and unavailable variations', () {
      final vm = ProductDetailsViewModel(variations: _illustrativeVariations());
      vm.selectVariation('var-does-not-exist');
      expect(vm.selectedVariation, isNull);

      vm.selectVariation('var-unavailable');
      expect(vm.selectedVariation, isNull);
      expect(vm.availablePackSizes, isEmpty);
      vm.dispose();
    });

    test('rejects invalid and unavailable pack sizes', () {
      final vm = ProductDetailsViewModel(variations: _illustrativeVariations());
      vm.selectPackSize('pack-whole-500'); // no variation selected
      expect(vm.selectedPackSize, isNull);

      vm.selectVariation('var-whole');
      vm.selectPackSize('pack-from-other-variation');
      expect(vm.selectedPackSize, isNull);

      vm.selectPackSize('pack-laps-1kg'); // belongs to another variation
      expect(vm.selectedPackSize, isNull);

      vm.selectPackSize('pack-whole-unavailable'); // unavailable
      expect(vm.selectedPackSize, isNull);
      vm.dispose();
    });

    test('variation with no available pack sizes exposes no pack sizes', () {
      final vm = ProductDetailsViewModel(variations: _illustrativeVariations());
      vm.selectVariation('var-wings');
      expect(vm.selectedVariation?.id, 'var-wings');
      expect(vm.availablePackSizes, isEmpty);
      vm.dispose();
    });

    test('initial identifiers are respected only when valid and available', () {
      final valid = ProductDetailsViewModel(
        variations: _illustrativeVariations(),
        initialVariationId: 'var-laps',
        initialPackSizeId: 'pack-laps-2kg',
      );
      expect(valid.selectedVariation?.id, 'var-laps');
      expect(valid.selectedPackSize?.id, 'pack-laps-2kg');
      valid.dispose();

      final invalid = ProductDetailsViewModel(
        variations: _illustrativeVariations(),
        initialVariationId: 'var-unavailable',
        initialPackSizeId: 'pack-laps-2kg',
      );
      expect(invalid.selectedVariation, isNull);
      expect(invalid.selectedPackSize, isNull);
      invalid.dispose();

      final crossVariation = ProductDetailsViewModel(
        variations: _illustrativeVariations(),
        initialVariationId: 'var-whole',
        initialPackSizeId: 'pack-laps-1kg',
      );
      expect(crossVariation.selectedVariation?.id, 'var-whole');
      expect(crossVariation.selectedPackSize, isNull);
      crossVariation.dispose();
    });

    test('selection state is isolated between products', () {
      final beef = ProductDetailsViewModel(
        variations: const <ProductVariation>[
          ProductVariation(
            id: 'beef-var',
            name: 'Beef Cut',
            packSizes: [PackSize(id: 'beef-pack', label: '1kg')],
          ),
        ],
      );
      final shrimp = ProductDetailsViewModel(
        variations: const <ProductVariation>[
          ProductVariation(
            id: 'shrimp-var',
            name: 'Peeled',
            packSizes: [PackSize(id: 'shrimp-pack', label: '500g')],
          ),
        ],
      );
      beef.selectVariation('beef-var');
      beef.selectPackSize('beef-pack');
      shrimp.selectVariation('shrimp-var');
      shrimp.selectPackSize('shrimp-pack');

      expect(beef.selectedVariation?.id, 'beef-var');
      expect(beef.selectedPackSize?.id, 'beef-pack');
      expect(beef.availablePackSizes.map((p) => p.id), ['beef-pack']);

      expect(shrimp.selectedVariation?.id, 'shrimp-var');
      expect(shrimp.selectedPackSize?.id, 'shrimp-pack');
      expect(shrimp.availablePackSizes.map((p) => p.id), ['shrimp-pack']);

      beef.selectPackSize('shrimp-pack'); // not valid for beef
      expect(beef.selectedPackSize?.id, 'beef-pack');

      beef.dispose();
      shrimp.dispose();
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

import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/data/models/product.dart';
import 'package:freshfreeze/data/models/product_option.dart';
import 'package:freshfreeze/data/repositories/product_repository.dart';

void main() {
  group('Product variation and pack-size model', () {
    test('product without configured variations retains empty variations', () {
      final product = ProductRepository.findById('frozen-beef')!;
      expect(product.variations, isEmpty);

      final custom = Product(
        id: 'p',
        name: 'Name',
        detail: 'Detail',
        category: 'Category',
        price: '₦1,000',
        available: true,
      );
      expect(custom.variations, isEmpty);
    });

    test(
      'pack size and variation expose stable identity, label and availability',
      () {
        const pack = PackSize(id: 'pack-1', label: '500g', available: false);
        expect(pack.id, 'pack-1');
        expect(pack.label, '500g');
        expect(pack.available, isFalse);

        const variation = ProductVariation(
          id: 'var-1',
          name: 'Whole',
          packSizes: <PackSize>[pack],
        );
        expect(variation.id, 'var-1');
        expect(variation.name, 'Whole');
        expect(variation.available, isTrue);
        expect(variation.packSizes, <PackSize>[pack]);
      },
    );

    test('model supports multiple variations with distinct pack sizes', () {
      const product = Product(
        id: 'p',
        name: 'Name',
        detail: 'Detail',
        category: 'Category',
        price: '₦1,000',
        available: true,
        variations: <ProductVariation>[
          ProductVariation(
            id: 'var-a',
            name: 'Variation A',
            packSizes: <PackSize>[
              PackSize(id: 'a-500', label: '500g'),
              PackSize(id: 'a-1kg', label: '1kg'),
            ],
          ),
          ProductVariation(
            id: 'var-b',
            name: 'Variation B',
            packSizes: <PackSize>[PackSize(id: 'b-2kg', label: '2kg')],
          ),
        ],
      );

      expect(product.variations, hasLength(2));
      expect(product.variations.first.packSizes.map((p) => p.label).toList(), [
        '500g',
        '1kg',
      ]);
      expect(product.variations.last.packSizes.map((p) => p.label).toList(), [
        '2kg',
      ]);
    });

    test('supports a single variation with multiple pack sizes and a variation with none', () {
      const single = ProductVariation(
        id: 'var-single',
        name: 'Only Variation',
        packSizes: <PackSize>[
          PackSize(id: 's-1', label: '500g'),
          PackSize(id: 's-2', label: '1kg'),
        ],
      );
      const none = ProductVariation(id: 'var-empty', name: 'No Packs');

      expect(single.packSizes, hasLength(2));
      expect(none.packSizes, isEmpty);
    });

    test('existing repository product data and identifiers are preserved', () {
      expect(ProductRepository.products.map((p) => p.id).toList(), [
        'frozen-beef',
        'chicken-laps',
        'turkey-wings',
        'frozen-fish',
        'frozen-shrimp',
        'mixed-vegetables',
      ]);
      expect(
        ProductRepository.products.every((p) => p.variations.isEmpty),
        isTrue,
      );
    });
  });
}

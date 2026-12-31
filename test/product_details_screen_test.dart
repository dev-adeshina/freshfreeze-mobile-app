import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/theme/app_colors.dart';
import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/data/models/product_option.dart';
import 'package:freshfreeze/ui/features/product_details/product_details_screen.dart';

// Illustrative test fixtures only; not approved FreshFreeze product offerings.
const List<ProductVariation> _illustrativeVariations = <ProductVariation>[
  ProductVariation(
    id: 'var-whole',
    name: 'Whole Chicken',
    packSizes: <PackSize>[
      PackSize(id: 'pack-whole-500', label: '500g'),
      PackSize(id: 'pack-whole-1kg', label: '1kg'),
      PackSize(id: 'pack-whole-2kg', label: '2kg', available: false),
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
    packSizes: <PackSize>[PackSize(id: 'pack-unavailable', label: '3kg')],
  ),
];

Color optionChipColor(WidgetTester tester, String label) {
  final container = tester.widget<Container>(
    find.ancestor(of: find.text(label), matching: find.byType(Container)).first,
  );
  return (container.decoration! as BoxDecoration).color!;
}

Future<void> tapOption(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.pump();
  await tester.tap(find.text(label));
  await tester.pump();
}

Finder quantityText(String value) => find.byWidgetPredicate(
  (w) => w is Text && w.data == value && w.style?.fontSize == 15,
);

void main() {
  testWidgets('ProductDetailsScreen renders product name and price', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(productId: 'frozen-beef'),
      ),
    );

    expect(find.text('Frozen Beef'), findsOneWidget);
    expect(find.text('₦8,500/kg'), findsOneWidget);
  });

  testWidgets('ProductDetailsScreen displays product description', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(productId: 'frozen-beef'),
      ),
    );

    await tester.drag(find.byType(ListView).first, const Offset(0, -200));
    await tester.pump();

    expect(find.text('Description'), findsOneWidget);
    expect(find.textContaining('Premium boneless beef'), findsOneWidget);
  });

  testWidgets(
    'shows no variation or pack-size selectors when no configured options exist',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const ProductDetailsScreen(productId: 'frozen-beef'),
        ),
      );

      expect(find.text('Select Variation'), findsNothing);
      expect(find.text('Select Pack Size'), findsNothing);
      expect(find.text('Select Weight'), findsNothing);
      expect(find.text('Whole Chicken'), findsNothing);
      expect(find.text('500g'), findsNothing);
      expect(find.text('1kg'), findsNothing);
      // Quantity stepper remains present.
      expect(find.byIcon(Icons.add), findsOneWidget);
      expect(quantityText('1'), findsOneWidget);
    },
  );

  testWidgets(
    'shows only available variations and no pack-size selector before a variation is chosen',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const ProductDetailsScreen(
            productId: 'frozen-beef',
            variations: _illustrativeVariations,
          ),
        ),
      );

      expect(find.text('Select Variation'), findsOneWidget);
      expect(find.text('Whole Chicken'), findsOneWidget);
      expect(find.text('Chicken Laps'), findsOneWidget);
      expect(find.text('Chicken Wings'), findsOneWidget);
      // Unavailable variation is not displayed/selectable.
      expect(find.text('Unavailable Variation'), findsNothing);
      expect(find.text('3kg'), findsNothing);
      expect(find.text('Select Pack Size'), findsNothing);
      // No default variation selected.
      expect(optionChipColor(tester, 'Whole Chicken'), AppColors.white);
      expect(optionChipColor(tester, 'Chicken Laps'), AppColors.white);
    },
  );

  testWidgets(
    'selecting a variation shows only its available pack sizes and updates selected state',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const ProductDetailsScreen(
            productId: 'frozen-beef',
            variations: _illustrativeVariations,
          ),
        ),
      );

      await tapOption(tester, 'Whole Chicken');

      expect(optionChipColor(tester, 'Whole Chicken'), AppColors.primaryBlue);
      expect(optionChipColor(tester, 'Chicken Laps'), AppColors.white);
      expect(find.text('Select Pack Size'), findsOneWidget);
      expect(find.text('500g'), findsOneWidget);
      expect(find.text('1kg'), findsOneWidget);
      // Unavailable pack size for this variation is not displayed/selectable.
      expect(find.text('2kg'), findsNothing);

      await tapOption(tester, '500g');
      expect(optionChipColor(tester, '500g'), AppColors.primaryBlue);
      expect(optionChipColor(tester, '1kg'), AppColors.white);

      await tapOption(tester, '1kg');
      expect(optionChipColor(tester, '1kg'), AppColors.primaryBlue);
      expect(optionChipColor(tester, '500g'), AppColors.white);
    },
  );

  testWidgets(
    'switching variations updates pack sizes, clears previous pack size and preserves quantity',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const ProductDetailsScreen(
            productId: 'frozen-beef',
            variations: _illustrativeVariations,
          ),
        ),
      );

      for (var i = 0; i < 12; i++) {
        await tester.tap(find.byIcon(Icons.add));
        await tester.pump();
      }
      expect(quantityText('13'), findsOneWidget);

      await tapOption(tester, 'Whole Chicken');
      await tapOption(tester, '500g');
      expect(optionChipColor(tester, '500g'), AppColors.primaryBlue);

      await tapOption(tester, 'Chicken Laps');

      expect(optionChipColor(tester, 'Chicken Laps'), AppColors.primaryBlue);
      expect(optionChipColor(tester, 'Whole Chicken'), AppColors.white);
      expect(find.text('500g'), findsNothing);
      expect(find.text('2kg'), findsOneWidget); // available for Chicken Laps
      expect(optionChipColor(tester, '2kg'), AppColors.white);
      expect(quantityText('13'), findsOneWidget);

      await tapOption(tester, '2kg');
      expect(optionChipColor(tester, '2kg'), AppColors.primaryBlue);
      expect(quantityText('13'), findsOneWidget);

      await tester.ensureVisible(find.byIcon(Icons.remove));
      await tester.pump();
      await tester.tap(find.byIcon(Icons.remove));
      await tester.pump();
      expect(quantityText('12'), findsOneWidget);
    },
  );

  testWidgets(
    'variation with no available pack sizes shows no pack-size selector',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const ProductDetailsScreen(
            productId: 'frozen-beef',
            variations: _illustrativeVariations,
          ),
        ),
      );

      await tapOption(tester, 'Chicken Wings');

      expect(optionChipColor(tester, 'Chicken Wings'), AppColors.primaryBlue);
      expect(find.text('Select Pack Size'), findsNothing);
      expect(find.text('500g'), findsNothing);
      expect(find.text('1kg'), findsNothing);
    },
  );

  testWidgets('selection state is isolated between different products', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(
          productId: 'frozen-beef',
          variations: _illustrativeVariations,
        ),
      ),
    );
    await tapOption(tester, 'Whole Chicken');
    await tapOption(tester, '500g');

    // Reset to a different product screen instance.
    await tester.pumpWidget(const MaterialApp(home: SizedBox.shrink()));
    await tester.pump();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(
          productId: 'frozen-shrimp',
          variations: <ProductVariation>[
            ProductVariation(
              id: 'shrimp-peeled',
              name: 'Peeled',
              packSizes: <PackSize>[PackSize(id: 'shrimp-500', label: '500g')],
            ),
          ],
        ),
      ),
    );

    expect(find.text('Frozen Shrimp'), findsOneWidget);
    expect(find.text('Whole Chicken'), findsNothing);
    expect(find.text('Chicken Laps'), findsNothing);
    expect(find.text('Select Pack Size'), findsNothing);
    expect(find.text('Peeled'), findsOneWidget);

    await tapOption(tester, 'Peeled');
    expect(find.text('Select Pack Size'), findsOneWidget);
    expect(find.text('500g'), findsOneWidget);
    expect(optionChipColor(tester, 'Peeled'), AppColors.primaryBlue);
    expect(optionChipColor(tester, '500g'), AppColors.white);
  });

  testWidgets('ProductDetailsScreen displays quantity stepper', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(productId: 'frozen-beef'),
      ),
    );

    expect(find.text('1'), findsOneWidget);
    expect(find.text('kg'), findsWidgets);
  });

  testWidgets('quantity starts at 1 and increment updates displayed quantity', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(productId: 'frozen-beef'),
      ),
    );

    expect(quantityText('1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(quantityText('2'), findsOneWidget);
    expect(quantityText('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(quantityText('3'), findsOneWidget);
  });

  testWidgets('decrement reduces quantity and is disabled at minimum 1', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(productId: 'frozen-beef'),
      ),
    );

    final decrement = tester.widget<GestureDetector>(
      find
          .ancestor(
            of: find.byIcon(Icons.remove),
            matching: find.byType(GestureDetector),
          )
          .first,
    );
    expect(decrement.onTap, isNull);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(quantityText('3'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(quantityText('2'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(quantityText('1'), findsOneWidget);

    final decrementAtMin = tester.widget<GestureDetector>(
      find
          .ancestor(
            of: find.byIcon(Icons.remove),
            matching: find.byType(GestureDetector),
          )
          .first,
    );
    expect(decrementAtMin.onTap, isNull);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(quantityText('1'), findsOneWidget);
  });

  testWidgets(
    'decrement control visually communicates disabled state at quantity 1',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const ProductDetailsScreen(productId: 'frozen-beef'),
        ),
      );

      BoxDecoration decorationFor(IconData icon) {
        return tester
                .widget<Container>(
                  find
                      .ancestor(
                        of: find.byIcon(icon),
                        matching: find.byType(Container),
                      )
                      .first,
                )
                .decoration!
            as BoxDecoration;
      }

      expect(
        decorationFor(Icons.remove).color,
        AppColors.secondaryText.withValues(alpha: 0.2),
      );
      expect(decorationFor(Icons.add).color, AppColors.primaryBlue);

      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();

      expect(decorationFor(Icons.remove).color, AppColors.primaryBlue);
    },
  );

  testWidgets('ProductDetailsScreen displays related products', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(productId: 'frozen-beef'),
      ),
    );

    await tester.drag(find.byType(ListView).first, const Offset(0, -600));
    await tester.pump();

    expect(find.text('Related Products'), findsOneWidget);
    expect(find.text('Frozen Chicken'), findsOneWidget);
    expect(find.text('Frozen Shrimp'), findsOneWidget);
    expect(find.text('Mixed Vegetables'), findsOneWidget);
  });

  testWidgets('ProductDetailsScreen displays purchase bar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(productId: 'frozen-beef'),
      ),
    );

    await tester.drag(find.byType(ListView).first, const Offset(0, -800));
    await tester.pump();

    expect(find.text('Add to Cart'), findsOneWidget);
  });

  testWidgets('ProductDetailsScreen displays availability placeholder', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(productId: 'frozen-beef'),
      ),
    );

    expect(find.text('In Stock'), findsOneWidget);
    expect(find.text('Same-day delivery in Ibadan'), findsOneWidget);
  });

  testWidgets('ProductDetailsScreen displays assurance row', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(productId: 'frozen-beef'),
      ),
    );

    await tester.drag(find.byType(ListView).first, const Offset(0, -150));
    await tester.pump();

    expect(find.text('Deep Frozen'), findsOneWidget);
    expect(find.text('Fast Delivery'), findsOneWidget);
    expect(find.text('Quality Checked'), findsOneWidget);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/features/product_details/product_details_screen.dart';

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
    expect(
      find.textContaining('Premium boneless beef'),
      findsOneWidget,
    );
  });

  testWidgets('ProductDetailsScreen displays weight options', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ProductDetailsScreen(productId: 'frozen-beef'),
      ),
    );

    expect(find.text('Select Weight'), findsOneWidget);
    expect(find.text('1kg'), findsOneWidget);
    expect(find.text('2kg'), findsOneWidget);
    expect(find.text('5kg'), findsOneWidget);
    expect(find.text('10kg'), findsOneWidget);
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
    expect(find.text('kg'), findsOneWidget);
  });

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

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/features/cart/cart_screen.dart';

void main() {
  testWidgets('CartScreen presents product and package lines', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const CartScreen(),
      ),
    );

    expect(find.text('Cart & Checkout'), findsOneWidget);
    expect(find.text('Chicken Laps'), findsOneWidget);
    expect(find.text('Boneless Beef'), findsOneWidget);
    expect(find.text('Owambe Pack'), findsOneWidget);
    expect(find.text('Promotional package • 5 items'), findsOneWidget);
  });

  testWidgets('CartScreen presents quantities prices and mock summary', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const CartScreen(),
      ),
    );

    expect(find.text('₦12,600'), findsOneWidget);
    expect(find.text('₦25,500'), findsOneWidget);
    expect(find.text('₦145,000'), findsOneWidget);
    expect(find.text('Subtotal (3 items)'), findsOneWidget);
    expect(find.text('₦183,100'), findsOneWidget);
    expect(find.text('Delivery Fee'), findsOneWidget);
    expect(find.text('₦1,000'), findsOneWidget);
    expect(find.text('Order Total'), findsOneWidget);
    expect(find.text('₦184,100'), findsOneWidget);
  });

  testWidgets('CartScreen quantity and removal controls do not mutate lines', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const CartScreen(),
      ),
    );

    expect(find.text('Chicken Laps'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.remove).first);
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pump();
    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pump();

    expect(find.text('Chicken Laps'), findsOneWidget);
    expect(find.text('1'), findsWidgets);
  });

  testWidgets('CartScreen displays empty-cart presentation', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const CartScreen(),
      ),
    );

    await tester.drag(find.byType(Scrollable).first, const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('Empty cart state'), findsOneWidget);
    expect(find.text('Your cart is empty. Add items from the catalogue or promotional packages.'), findsOneWidget);
  });

  testWidgets('CartScreen displays informational notice', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const CartScreen(),
      ),
    );

    expect(find.text('Cart notice'), findsOneWidget);
    expect(find.textContaining('Some item prices may have changed'), findsOneWidget);
  });

  testWidgets('CartScreen allows scrolling long cart contents', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const CartScreen(),
      ),
    );

    await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
    await tester.pumpAndSettle();

    expect(find.text('Empty cart state'), findsOneWidget);
  });

  testWidgets('CartScreen Place Order button is disabled', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const CartScreen(),
      ),
    );

    await tester.drag(find.byType(Scrollable).first, const Offset(0, -250));
    await tester.pumpAndSettle();
    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);
    expect(find.text('Place Order'), findsOneWidget);
  });

  testWidgets('CartScreen does not display checkout or transaction controls', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const CartScreen(),
      ),
    );

    expect(find.text('Checkout'), findsNothing);
    expect(find.text('Payment'), findsNothing);
  });
}

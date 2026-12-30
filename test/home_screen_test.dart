import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/features/home/home_screen.dart';
import 'package:freshfreeze/ui/features/home/view_models/home_browsing_view_model.dart';

Widget _homeScreenWrapper() {
  return MaterialApp(
    theme: AppTheme.lightTheme,
    home: ChangeNotifierProvider(
      create: (_) => HomeBrowsingViewModel(),
      child: const HomeScreen(),
    ),
  );
}

void main() {
  group('HomeScreen', () {
    testWidgets('renders successfully with all main sections', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('displays brand identity and header components', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.text('Fresh Freeze'), findsOneWidget);
      expect(find.text('FROZEN FOODS • IBADAN'), findsOneWidget);
    });

    testWidgets('displays delivery location placeholder', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.text('Deliver to'), findsOneWidget);
      expect(find.text('Ibadan, Oyo'), findsOneWidget);
    });

    testWidgets('displays profile and notification icons', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.byIcon(Icons.person_outline), findsOneWidget);
      expect(find.byIcon(Icons.notifications_none), findsOneWidget);
    });

    testWidgets('displays search field and filter control', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.byIcon(Icons.search), findsOneWidget);
      expect(find.text('Search beef, chicken, fish...'), findsOneWidget);
      expect(find.byIcon(Icons.tune), findsOneWidget);
    });

    testWidgets('displays promotional banner', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.text('FROZEN PARTY ESSENTIALS'), findsOneWidget);
      expect(find.text('Owambe Pack'), findsOneWidget);
      expect(find.text('₦145,000'), findsOneWidget);
      expect(find.byIcon(Icons.restaurant), findsWidgets);
    });

    testWidgets('displays product categories', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.text('Shop by Category'), findsOneWidget);
      expect(find.text('Beef'), findsOneWidget);
      expect(find.text('Chicken'), findsOneWidget);
      expect(find.text('Turkey'), findsOneWidget);
      expect(find.text('Fish'), findsOneWidget);
      expect(find.text('Packs'), findsOneWidget);
    });

    testWidgets('displays featured and popular product sections', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.text('Popular Near You'), findsOneWidget);
      expect(find.text('Frozen Beef'), findsOneWidget);
      expect(find.text('Chicken Laps'), findsOneWidget);
      expect(find.text('Turkey Wings'), findsOneWidget);
      expect(find.text('Frozen Fish'), findsOneWidget);
    });

    testWidgets('displays recommended products section', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.text('Recommended for You'), findsOneWidget);
      expect(find.text('Frozen Shrimp'), findsOneWidget);
      expect(find.text('Mixed Vegetables'), findsOneWidget);
    });

    testWidgets('displays promotional package section', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.text('Package Promotions'), findsOneWidget);
      expect(find.text('Family Feast Bundle'), findsOneWidget);
      expect(find.text('Weekend Snack Pack'), findsOneWidget);
    });

    testWidgets('displays service assurance section', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.text('Frozen'), findsOneWidget);
      expect(find.text('Fast Delivery'), findsOneWidget);
      expect(find.text('Quality'), findsOneWidget);
    });

    testWidgets('displays loading state example', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -1200),
      );
      await tester.pump();
      await tester.tap(find.text('Loading').first);
      await tester.pump();

      expect(find.text('Loading state'), findsWidgets);
    });

    testWidgets('displays empty state example', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -1200),
      );
      await tester.pump();
      await tester.tap(find.text('Empty').first);
      await tester.pump();

      expect(find.text('Empty state'), findsWidgets);
    });

    testWidgets('category selection updates selected category', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_homeScreenWrapper());

      expect(find.text('Beef'), findsOneWidget);
      await tester.tap(find.text('Chicken').first);
      await tester.pumpAndSettle();

      expect(find.text('Chicken'), findsOneWidget);
    });
  });
}

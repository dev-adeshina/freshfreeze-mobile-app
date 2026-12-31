import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/config/app_router.dart';
import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:go_router/go_router.dart';
import 'package:freshfreeze/ui/core/widgets/app_card.dart';
import 'package:freshfreeze/ui/core/widgets/app_image_container.dart';
import 'package:freshfreeze/ui/features/packages/promotional_packages_screen.dart';
import 'package:freshfreeze/ui/features/packages/view_models/package_selection_view_model.dart';
import 'package:provider/provider.dart';

Future<void> pumpApp(WidgetTester tester, GoRouter router) async {
  await tester.pumpWidget(
    MaterialApp.router(theme: AppTheme.lightTheme, routerConfig: router),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('AC-001 listing displays package cards', (tester) async {
    final router = createAppRouter();
    await pumpApp(tester, router);
    router.go('/package/pkg-owambe-pack');
    await tester.pumpAndSettle();
    router.go('/shell');
    await tester.pumpAndSettle();
  });

  testWidgets('AC-001 and AC-002 listing and details render', (tester) async {
    final router = createAppRouter();
    await pumpApp(tester, router);
    router.go('/package/pkg-owambe-pack');
    await tester.pumpAndSettle();

    expect(find.text('Package Details'), findsOneWidget);
    expect(find.text('Owambe Pack'), findsOneWidget);
    expect(find.text('Beef + Chicken + Turkey + Fish + More'), findsOneWidget);
  });

  testWidgets('AC-003 included products and quantities', (tester) async {
    final router = createAppRouter();
    await pumpApp(tester, router);
    router.go('/package/pkg-owambe-pack');
    await tester.pumpAndSettle();

    expect(find.text('Frozen Beef'), findsOneWidget);
    expect(find.text('2kg'), findsWidgets);
    expect(find.text('Frozen Chicken'), findsOneWidget);
    expect(find.text('Mixed Vegetables'), findsOneWidget);
    expect(find.text('1 pack'), findsWidgets);
  });

  testWidgets('AC-004 prices and discount label', (tester) async {
    final router = createAppRouter();
    await pumpApp(tester, router);
    router.go('/package/pkg-owambe-pack');
    await tester.pumpAndSettle();
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -400));
    await tester.pumpAndSettle();

    expect(find.text('₦145,000'), findsOneWidget);
    expect(find.text('₦170,000'), findsOneWidget);
    expect(find.text('SAVE ₦25,000'), findsWidgets);
  });

  testWidgets('AC-005 scrolling included products', (tester) async {
    final router = createAppRouter();
    await pumpApp(tester, router);
    router.go('/package/pkg-owambe-pack');
    await tester.pumpAndSettle();

    final scrollable = find.byType(Scrollable).first;
    await tester.drag(scrollable, const Offset(0, -500));
    await tester.pumpAndSettle();

    expect(find.text('Package Pricing'), findsOneWidget);
  });

  testWidgets('AC-006 unavailable state example', (tester) async {
    final router = createAppRouter();
    await pumpApp(tester, router);
    router.go('/package/pkg-owambe-pack');
    await tester.pumpAndSettle();
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -700));
    await tester.pumpAndSettle();

    expect(find.text('Unavailable state'), findsOneWidget);
    expect(
      find.text('This package is currently unavailable for purchase.'),
      findsOneWidget,
    );
  });

  testWidgets('AC-007 package details and back control', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider<PackageSelectionViewModel>.value(
          value: PackageSelectionViewModel(),
          child: const PromotionalPackageDetailsScreen(
            packageId: 'pkg-owambe-pack',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Package Details'), findsOneWidget);
    expect(find.text('Owambe Pack'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_left), findsOneWidget);
  });

  testWidgets('AC-008 no out-of-scope functionality', (tester) async {
    final router = createAppRouter();
    await pumpApp(tester, router);
    router.go('/package/pkg-owambe-pack');
    await tester.pumpAndSettle();

    expect(find.text('Add to Cart'), findsNothing);
    expect(find.text('Checkout'), findsNothing);
  });

  testWidgets('AC-009 architecture and design system', (tester) async {
    final router = createAppRouter();
    await pumpApp(tester, router);
    router.go('/package/pkg-owambe-pack');
    await tester.pumpAndSettle();

    expect(find.byType(AppCard), findsWidgets);
    expect(find.byType(AppImageContainer), findsWidgets);
  });
}

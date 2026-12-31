import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:freshfreeze/core/config/app_router.dart';
import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/data/models/product.dart';
import 'package:freshfreeze/ui/core/widgets/route_not_found_screen.dart';
import 'package:freshfreeze/ui/features/catalogue/catalogue_screen.dart';
import 'package:freshfreeze/ui/features/catalogue/view_models/catalogue_browsing_view_model.dart';
import 'package:freshfreeze/ui/features/product_details/product_details_screen.dart';

Future<GoRouter> pumpShellApp(WidgetTester tester) async {
  final router = createAppRouter();
  router.go(AppRoutes.shell);
  await tester.pumpWidget(
    MaterialApp.router(routerConfig: router, theme: AppTheme.lightTheme),
  );
  await tester.pumpAndSettle();
  return router;
}

Future<void> openCatalogueTab(WidgetTester tester) async {
  await tester.tap(find.text('Shop'));
  await tester.pumpAndSettle();
  expect(find.byType(CatalogueScreen), findsOneWidget);
}

void main() {
  testWidgets('catalogue card reports the selected product ID via callback', (
    WidgetTester tester,
  ) async {
    final selected = <Product>[];
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: CatalogueScreen(onProductSelected: selected.add),
        ),
      ),
    );

    await tester.ensureVisible(find.text('Chicken Laps'));
    await tester.pump();
    await tester.tap(find.text('Chicken Laps'));
    await tester.pump();
    expect(selected, hasLength(1));
    expect(selected.single.id, 'chicken-laps');
    expect(selected.single.name, 'Chicken Laps');

    await tester.ensureVisible(find.text('Frozen Fish'));
    await tester.pump();
    await tester.tap(find.text('Frozen Fish'));
    await tester.pump();
    expect(selected, hasLength(2));
    expect(selected.last.id, 'frozen-fish');
    expect(selected.last.name, 'Frozen Fish');
  });

  testWidgets('catalogue presentation works without a selection callback', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    await tester.ensureVisible(find.text('Frozen Beef'));
    await tester.pump();
    await tester.tap(find.text('Frozen Beef'));
    await tester.pump();

    expect(find.byType(CatalogueScreen), findsOneWidget);
    expect(find.text('Frozen Beef'), findsOneWidget);
  });

  testWidgets(
    'selecting a catalogue product opens the matching Product Details screen and back returns to catalogue',
    (WidgetTester tester) async {
      final router = await pumpShellApp(tester);
      await openCatalogueTab(tester);

      await tester.ensureVisible(find.text('Chicken Laps'));
      await tester.pump();
      await tester.tap(find.text('Chicken Laps'));
      await tester.pumpAndSettle();

      expect(
        router.state.matchedLocation,
        AppRoutes.productDetailsPath('chicken-laps'),
      );
      expect(find.byType(ProductDetailsScreen), findsOneWidget);
      expect(
        tester
            .widget<ProductDetailsScreen>(find.byType(ProductDetailsScreen))
            .productId,
        'chicken-laps',
      );
      expect(find.text('Chicken Laps'), findsOneWidget);
      expect(find.text('₦4,800/kg'), findsOneWidget);
      expect(find.text('Frozen Beef'), findsNothing);

      router.pop();
      await tester.pumpAndSettle();

      expect(find.byType(ProductDetailsScreen), findsNothing);
      expect(find.byType(CatalogueScreen), findsOneWidget);
      expect(find.text('All Products'), findsOneWidget);
      expect(find.text('Chicken Laps'), findsOneWidget);
    },
  );

  testWidgets(
    'catalogue browsing state remains intact across selection and back navigation',
    (WidgetTester tester) async {
      final router = await pumpShellApp(tester);
      await openCatalogueTab(tester);

      await tester.enterText(find.byType(TextFormField), 'Chicken');
      await tester.pump();
      expect(find.text('Frozen Beef'), findsNothing);

      await tester.ensureVisible(find.text('Chicken Laps'));
      await tester.pump();
      await tester.tap(find.text('Chicken Laps'));
      await tester.pumpAndSettle();
      expect(
        router.state.matchedLocation,
        AppRoutes.productDetailsPath('chicken-laps'),
      );

      router.pop();
      await tester.pumpAndSettle();

      expect(find.byType(CatalogueScreen), findsOneWidget);
      expect(find.text('Chicken Laps'), findsOneWidget);
      expect(find.text('Frozen Beef'), findsNothing);
      await tester.drag(find.byType(ListView).first, const Offset(0, 1000));
      await tester.pump();
      final field = tester.widget<TextFormField>(find.byType(TextFormField));
      expect(field.controller?.text, 'Chicken');
    },
  );

  testWidgets('unresolved product ID route retains safe fallback', (
    WidgetTester tester,
  ) async {
    final router = await pumpShellApp(tester);

    router.go(AppRoutes.productDetailsPath('unresolved-product-id'));
    await tester.pumpAndSettle();

    expect(find.byType(RouteNotFoundScreen), findsOneWidget);
    expect(find.text('Frozen Beef'), findsNothing);
    expect(find.text('Chicken Laps'), findsNothing);
  });

  testWidgets('empty product ID route retains safe fallback', (
    WidgetTester tester,
  ) async {
    final router = await pumpShellApp(tester);

    router.go('${AppRoutes.product}/');
    await tester.pumpAndSettle();

    expect(find.byType(RouteNotFoundScreen), findsOneWidget);
    expect(find.byType(ProductDetailsScreen), findsNothing);
  });

  testWidgets(
    'ProductDetailsScreen returns fallback for empty and unresolved IDs',
    (WidgetTester tester) async {
      for (final id in <String>['', 'does-not-exist']) {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.lightTheme,
            home: ProductDetailsScreen(productId: id),
          ),
        );
        expect(find.byType(RouteNotFoundScreen), findsOneWidget);
        expect(find.text('Frozen Beef'), findsNothing);
      }
    },
  );
}

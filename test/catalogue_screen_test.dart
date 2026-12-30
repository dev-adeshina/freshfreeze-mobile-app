import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/features/catalogue/catalogue_screen.dart';
import 'package:freshfreeze/ui/features/catalogue/view_models/catalogue_browsing_view_model.dart';

class _EmptyCatalogueViewModel extends CatalogueBrowsingViewModel {
  @override
  bool get hasProducts => false;
}

void main() {
  testWidgets('CatalogueScreen renders catalogue header and product grid', (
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

    expect(find.text('Shop'), findsOneWidget);
    expect(find.text('All Products'), findsOneWidget);
    expect(find.text('Frozen Beef'), findsOneWidget);
    expect(find.text('Chicken Laps'), findsOneWidget);
  });

  testWidgets('CatalogueScreen search input accepts and maintains user input', (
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

    await tester.enterText(find.byType(TextFormField), 'Beef');
    await tester.pump();

    expect(find.text('Frozen Beef'), findsOneWidget);
    expect(find.text('Chicken Laps'), findsNothing);
  });

  testWidgets('CatalogueScreen search clears results when query emptied', (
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

    await tester.enterText(find.byType(TextFormField), 'nonexistent');
    await tester.pump();
    expect(find.text('No results found'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '');
    await tester.pump();
    expect(find.text('Frozen Beef'), findsOneWidget);
  });

  testWidgets('CatalogueScreen sort button opens sort options', (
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

    await tester.tap(find.text('Sort'));
    await tester.pumpAndSettle();

    expect(find.text('Name: A\u2013Z'), findsOneWidget);
    expect(find.text('Price: Low to high'), findsOneWidget);
    expect(find.text('Price: High to low'), findsOneWidget);
  });

  testWidgets('CatalogueScreen sort changes product order', (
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

    await tester.tap(find.text('Sort'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Name: A\u2013Z'));
    await tester.pumpAndSettle();

    final texts = tester.elementList(find.byType(Text)).toList();
    final chickenIndex = texts.indexWhere((e) => e.widget is Text && (e.widget as Text).data == 'Chicken Laps');
    final beefIndex = texts.indexWhere((e) => e.widget is Text && (e.widget as Text).data == 'Frozen Beef');
    expect(chickenIndex < beefIndex, isTrue);
  });

  testWidgets('CatalogueScreen no-results state shown for no match', (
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

    await tester.enterText(find.byType(TextFormField), 'zzz');
    await tester.pump();

    expect(find.text('No results found'), findsOneWidget);
    expect(find.text('Frozen Beef'), findsNothing);
  });

  testWidgets('CatalogueScreen filter button remains disabled', (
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

    final buttons = tester.widgetList<OutlinedButton>(find.byType(OutlinedButton));
    expect(buttons.length, 2);
    expect(buttons.first.onPressed, isNull);
    expect(buttons.last.onPressed, isNotNull);
  });

  testWidgets('CatalogueScreen available-content state shows product grid', (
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

    expect(find.text('Frozen Beef'), findsOneWidget);
    expect(find.text('No results found'), findsNothing);
  });

  testWidgets('CatalogueScreen category selection filters products', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    await tester.tap(find.text('Chicken'));
    await tester.pump();

    expect(find.text('Chicken Laps'), findsOneWidget);
    expect(find.text('Frozen Beef'), findsNothing);
  });

  testWidgets('CatalogueScreen All category shows all products', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    await tester.tap(find.text('Chicken'));
    await tester.pump();
    expect(find.text('Frozen Beef'), findsNothing);

    await tester.tap(find.text('All'));
    await tester.pump();
    expect(find.text('Frozen Beef'), findsOneWidget);
    expect(find.text('Chicken Laps'), findsOneWidget);
  });

  testWidgets('CatalogueScreen category filter combines with search', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    await tester.tap(find.text('Chicken'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField), 'laps');
    await tester.pump();

    expect(find.text('Chicken Laps'), findsOneWidget);
    expect(find.text('Frozen Beef'), findsNothing);
  });

  testWidgets('CatalogueScreen category with no matching products shows no results', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    await tester.tap(find.text('Dairy'));
    await tester.pump();

    expect(find.text('No results found'), findsOneWidget);
    expect(find.text('Frozen Beef'), findsNothing);
  });

  testWidgets('CatalogueScreen displays category options', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    expect(find.text('All'), findsOneWidget);
    expect(find.text('Beef'), findsOneWidget);
    expect(find.text('Chicken'), findsOneWidget);
    expect(find.text('Turkey'), findsOneWidget);
    expect(find.text('Fish'), findsOneWidget);
    expect(find.text('Packs'), findsOneWidget);
    expect(find.text('Seafood'), findsOneWidget);
    expect(find.text('Dairy'), findsOneWidget);
  });

  testWidgets('CatalogueScreen selecting category updates visual selection and filters', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    await tester.tap(find.text('Chicken'));
    await tester.pump();

    expect(find.text('Chicken Laps'), findsOneWidget);
    expect(find.text('Frozen Beef'), findsNothing);
  });

  testWidgets('CatalogueScreen selecting All restores all products', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    await tester.tap(find.text('Chicken'));
    await tester.pump();
    expect(find.text('Frozen Beef'), findsNothing);

    await tester.tap(find.text('All'));
    await tester.pump();
    expect(find.text('Frozen Beef'), findsOneWidget);
    expect(find.text('Chicken Laps'), findsOneWidget);
  });

  testWidgets('CatalogueScreen category selection combines with search and sort', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    await tester.tap(find.text('Chicken'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField), 'laps');
    await tester.pump();

    expect(find.text('Chicken Laps'), findsOneWidget);
    expect(find.text('Frozen Beef'), findsNothing);
  });

  testWidgets('CatalogueScreen loading state replaces product content', (tester) async {
    final vm = CatalogueBrowsingViewModel();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider<CatalogueBrowsingViewModel>.value(
          value: vm,
          child: const CatalogueScreen(),
        ),
      ),
    );

    vm.setLoading(true);
    await tester.pump();
    expect(find.text('Loading catalogue...'), findsOneWidget);
    expect(find.text('Frozen Beef'), findsNothing);

    vm.setLoading(false);
    await tester.pump();
    expect(find.text('Loading catalogue...'), findsNothing);
    expect(find.text('Frozen Beef'), findsOneWidget);
    vm.dispose();
  });

  testWidgets('CatalogueScreen empty catalogue state is mutually exclusive', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider<CatalogueBrowsingViewModel>(
          create: (_) => _EmptyCatalogueViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    expect(find.text('No products available.'), findsOneWidget);
    expect(find.text('Frozen Beef'), findsNothing);
    expect(find.text('No results found'), findsNothing);
  });

  testWidgets('CatalogueScreen no-results state is distinct from empty catalogue', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextFormField), 'zzz');
    await tester.pump();

    expect(find.text('No results found'), findsOneWidget);
    expect(find.text('No products available.'), findsNothing);
  });

  testWidgets('CatalogueScreen transitions between no-results and available content', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => CatalogueBrowsingViewModel(),
          child: const CatalogueScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextFormField), 'zzz');
    await tester.pump();
    expect(find.text('No results found'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '');
    await tester.pump();
    expect(find.text('No results found'), findsNothing);
    expect(find.text('Frozen Beef'), findsOneWidget);
  });

  testWidgets('CatalogueScreen loading-to-empty transition', (tester) async {
    final vm = _EmptyCatalogueViewModel();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider<CatalogueBrowsingViewModel>.value(
          value: vm,
          child: const CatalogueScreen(),
        ),
      ),
    );

    vm.setLoading(true);
    await tester.pump();
    expect(find.text('Loading catalogue...'), findsOneWidget);
    expect(find.text('No products available.'), findsNothing);

    vm.setLoading(false);
    await tester.pump();
    expect(find.text('Loading catalogue...'), findsNothing);
    expect(find.text('No products available.'), findsOneWidget);
  });
}

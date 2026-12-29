import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/features/catalogue/catalogue_screen.dart';
import 'package:freshfreeze/ui/features/catalogue/view_models/catalogue_browsing_view_model.dart';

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
}

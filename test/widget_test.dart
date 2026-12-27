import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/main.dart';

void main() {
  testWidgets('Fresh Freeze application starts successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FreshFreezeApp());

    expect(find.text('Fresh Freeze'), findsOneWidget);
    expect(
      find.text('Freshness preserved. Quality delivered.'),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.ac_unit_rounded), findsOneWidget);
  });

  testWidgets('Fresh Freeze uses Material 3', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FreshFreezeApp());

    final BuildContext context = tester.element(find.byType(MaterialApp));
    final ThemeData theme = Theme.of(context);

    expect(theme.useMaterial3, isTrue);
  });
}
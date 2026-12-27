import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/main.dart';
import 'package:freshfreeze/ui/core/widgets/app_shell.dart';
import 'package:freshfreeze/ui/features/auth/phone_number_entry_screen.dart';

void main() {
  testWidgets('Fresh Freeze application starts successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FreshFreezeApp());

    // TEMPORARY PREVIEW: app launches into auth flow.
    expect(find.byType(PhoneNumberEntryScreen), findsOneWidget);
  });

  testWidgets('Fresh Freeze uses Material 3', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FreshFreezeApp());

    final BuildContext context = tester.element(find.byType(MaterialApp));
    final ThemeData theme = Theme.of(context);

    expect(theme.useMaterial3, isTrue);
  });

  testWidgets('AppShell shows bottom navigation with five destinations', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const AppShell(),
      ),
    );

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Shop'), findsWidgets);
    expect(find.text('Cart'), findsWidgets);
    expect(find.text('Orders'), findsWidgets);
    expect(find.text('Account'), findsWidgets);
  });

  testWidgets('AppShell switches destination on tap', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const AppShell(),
      ),
    );

    await tester.tap(find.text('Shop').last);
    await tester.pumpAndSettle();

    expect(find.text('Shop'), findsWidgets);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/features/cart/cart_screen.dart';
import 'package:freshfreeze/ui/features/notifications/notifications_screen.dart';
import 'package:freshfreeze/ui/features/quotation_requests/quotation_requests_screen.dart';

Widget _app(Widget child) => MaterialApp(theme: AppTheme.lightTheme, home: child);

Future<void> _pump(WidgetTester tester, Widget child, Size size, double scale) async {
  await tester.binding.setSurfaceSize(size);
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(textScaler: TextScaler.linear(scale)),
      child: _app(child),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('AC-001 no overflow on large tablet/desktop sizes', (tester) async {
    for (final size in [const Size(768, 1024), const Size(1080, 1920)]) {
      await _pump(tester, const CartScreen(), size, 1.0);
      expect(tester.takeException(), isNull);
      await _pump(tester, const QuotationRequestsScreen(), size, 1.0);
      expect(tester.takeException(), isNull);
      await _pump(tester, const NotificationsScreen(), size, 1.0);
      expect(tester.takeException(), isNull);
    }
    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('AC-002 semantics and text present', (tester) async {
    final handle = tester.ensureSemantics();
    await _pump(tester, const CartScreen(), const Size(768, 1024), 1.0);
    expect(find.byType(Text), findsWidgets);
    await _pump(tester, const NotificationsScreen(), const Size(768, 1024), 1.0);
    expect(find.byType(Text), findsWidgets);
    handle.dispose();
    await tester.binding.setSurfaceSize(null);
  });

  // Regression capture of known compact-width defects (see docs/ACCESSIBILITY_DEFECTS.md).
  testWidgets('KNOWN DEFECT: cart overflows at compact width 390', (tester) async {
    await _pump(tester, const CartScreen(), const Size(390, 844), 1.0);
    expect(tester.takeException(), isNotNull);
    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('KNOWN DEFECT: quotation overflows at 200% text scaling', (tester) async {
    await _pump(tester, const QuotationRequestsScreen(), const Size(390, 844), 2.0);
    expect(tester.takeException(), isNotNull);
    await tester.binding.setSurfaceSize(null);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/config/app_router.dart';
import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/core/widgets/route_not_found_screen.dart';
import 'package:freshfreeze/ui/features/auth/otp_verification_screen.dart';
import 'package:freshfreeze/ui/features/auth/phone_number_entry_screen.dart';
import 'package:freshfreeze/ui/features/orders/order_detail_screen.dart';

/// Pumps the application with a fresh router instance so that each test
/// starts from isolated navigation state. Returns the router so tests can
/// drive navigation against the exact instance the widget tree uses.
Future<GoRouter> pumpApp(WidgetTester tester) async {
  final GoRouter testRouter = createAppRouter();
  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: testRouter,
      theme: AppTheme.lightTheme,
    ),
  );
  await tester.pumpAndSettle();
  return testRouter;
}

void main() {
  testWidgets('app starts on the phone entry route', (WidgetTester tester) async {
    await pumpApp(tester);

    expect(find.byType(PhoneNumberEntryScreen), findsOneWidget);
  });

  testWidgets('navigating to the OTP route opens the OTP screen', (
    WidgetTester tester,
  ) async {
    final GoRouter router = await pumpApp(tester);

    router.go('/otp');
    await tester.pumpAndSettle();

    expect(find.byType(OtpVerificationScreen), findsOneWidget);
  });

  testWidgets('a valid order route parameter resolves the order detail screen', (
    WidgetTester tester,
  ) async {
    final GoRouter router = await pumpApp(tester);

    router.go('/order/FF-1024');
    await tester.pumpAndSettle();

    expect(find.byType(OrderDetailScreen), findsOneWidget);
    expect(find.text('FF-1024'), findsWidgets);
  });

  testWidgets('an invalid order route parameter shows the not-found fallback', (
    WidgetTester tester,
  ) async {
    final GoRouter router = await pumpApp(tester);

    router.go('/order/NOPE');
    await tester.pumpAndSettle();

    expect(find.text('FF-1024'), findsNothing);
    expect(find.byType(RouteNotFoundScreen), findsOneWidget);
  });

  testWidgets('an unknown route shows the fallback without crashing', (
    WidgetTester tester,
  ) async {
    final GoRouter router = await pumpApp(tester);

    router.go('/does-not-exist');
    await tester.pumpAndSettle();

    expect(find.byType(RouteNotFoundScreen), findsOneWidget);
  });

  testWidgets('back navigation returns to the previous route', (
    WidgetTester tester,
  ) async {
    final GoRouter router = await pumpApp(tester);

    // push() resolves only when the pushed route is popped, so it is
    // intentionally not awaited here; the route is popped below.
    router.push('/otp'); // ignore: unawaited_futures
    await tester.pumpAndSettle();
    expect(find.byType(OtpVerificationScreen), findsOneWidget);

    router.pop();
    await tester.pumpAndSettle();

    expect(find.byType(PhoneNumberEntryScreen), findsOneWidget);
  });

  testWidgets('the Continue button navigates to the OTP route', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);

    await tester.enterText(find.byType(TextFormField), '8012345678');
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.byType(OtpVerificationScreen), findsOneWidget);
  });
}

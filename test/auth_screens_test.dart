import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/core/widgets/app_text_field.dart';
import 'package:freshfreeze/ui/features/auth/phone_number_entry_screen.dart';
import 'package:freshfreeze/ui/features/auth/otp_verification_screen.dart';

void main() {
  testWidgets('PhoneNumberEntryScreen renders phone field and continue button',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const PhoneNumberEntryScreen(),
      ),
    );

    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Enter your phone number'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
    expect(find.byType(AppTextField), findsOneWidget);
  });

  testWidgets('PhoneNumberEntryScreen continue button disabled when empty',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const PhoneNumberEntryScreen(),
      ),
    );

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('PhoneNumberEntryScreen continue button enabled when phone entered',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const PhoneNumberEntryScreen(),
      ),
    );

    await tester.enterText(find.byType(TextFormField), '8012345678');
    await tester.pump();

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNotNull);
  });

  testWidgets('OtpVerificationScreen renders six OTP fields and verify button',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const OtpVerificationScreen(),
      ),
    );

    expect(find.text('Verify Code'), findsOneWidget);
    expect(find.text('Enter verification code'), findsOneWidget);
    expect(find.text('Verify'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(6));
  });

  testWidgets('OtpVerificationScreen verify button disabled when incomplete',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const OtpVerificationScreen(),
      ),
    );

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('OtpVerificationScreen shows resend countdown', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const OtpVerificationScreen(),
      ),
    );

    expect(find.textContaining('Resend code in'), findsOneWidget);
  });
}

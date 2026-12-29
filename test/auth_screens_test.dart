import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freshfreeze/core/theme/app_theme.dart';
import 'package:freshfreeze/ui/core/widgets/app_text_field.dart';
import 'package:freshfreeze/ui/features/auth/phone_number_entry_screen.dart';
import 'package:freshfreeze/ui/features/auth/otp_verification_screen.dart';
import 'package:freshfreeze/ui/features/auth/view_models/phone_number_entry_view_model.dart';
import 'package:freshfreeze/ui/features/auth/view_models/otp_verification_view_model.dart';

void main() {
  testWidgets('PhoneNumberEntryScreen renders phone field and continue button',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => PhoneNumberEntryViewModel(),
          child: const PhoneNumberEntryScreen(),
        ),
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
        home: ChangeNotifierProvider(
          create: (_) => PhoneNumberEntryViewModel(),
          child: const PhoneNumberEntryScreen(),
        ),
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
        home: ChangeNotifierProvider(
          create: (_) => PhoneNumberEntryViewModel(),
          child: const PhoneNumberEntryScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextFormField), '8012345678');
    await tester.pump();

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNotNull);
  });

  testWidgets('PhoneNumberEntryScreen empty submission shows validation feedback',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => PhoneNumberEntryViewModel(),
          child: const PhoneNumberEntryScreen(),
        ),
      ),
    );

    // Tapping Continue while empty is not possible (disabled), so trigger
    // validation through the button's callback path by verifying the ViewModel
    // reports an error state after validate().
    final vm = tester
        .element(find.byType(PhoneNumberEntryScreen))
        .read<PhoneNumberEntryViewModel>();
    vm.validate();
    await tester.pump();

    expect(find.text('Phone number is required.'), findsOneWidget);
  });

  testWidgets('OtpVerificationScreen renders six OTP fields and verify button',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => OtpVerificationViewModel(),
          child: const OtpVerificationScreen(),
        ),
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
        home: ChangeNotifierProvider(
          create: (_) => OtpVerificationViewModel(),
          child: const OtpVerificationScreen(),
        ),
      ),
    );

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('OtpVerificationScreen shows resend countdown', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => OtpVerificationViewModel(),
          child: const OtpVerificationScreen(),
        ),
      ),
    );

    expect(find.textContaining('Resend code in'), findsOneWidget);
  });

  testWidgets('OtpVerificationScreen incomplete submit shows validation feedback',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => OtpVerificationViewModel(),
          child: const OtpVerificationScreen(),
        ),
      ),
    );

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);

    // Trigger validation via the ViewModel to confirm feedback is produced.
    final vm = tester
        .element(find.byType(OtpVerificationScreen))
        .read<OtpVerificationViewModel>();
    vm.validate();
    await tester.pump();

    expect(find.text('Please complete the verification code.'), findsOneWidget);
  });

  testWidgets('OtpVerificationScreen entering digits enables verify button',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider(
          create: (_) => OtpVerificationViewModel(),
          child: const OtpVerificationScreen(),
        ),
      ),
    );

    // Enter a digit into each of the six positions.
    final fields = find.byType(TextField);
    for (int i = 0; i < 6; i++) {
      await tester.enterText(fields.at(i), '${i + 1}');
    }
    await tester.pump();

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNotNull);
  });
}

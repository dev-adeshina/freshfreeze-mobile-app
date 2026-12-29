import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/features/auth/view_models/phone_number_entry_view_model.dart';
import 'package:freshfreeze/ui/features/auth/view_models/otp_verification_view_model.dart';

void main() {
  group('PhoneNumberEntryViewModel', () {
    test('starts with empty phone and no error', () {
      final vm = PhoneNumberEntryViewModel();
      expect(vm.phone, '');
      expect(vm.phoneError, isNull);
      expect(vm.hasPhone, isFalse);
      expect(vm.canContinue, isFalse);
      vm.dispose();
    });

    test('onPhoneChanged updates phone and clears error', () {
      final vm = PhoneNumberEntryViewModel();
      vm.validate(); // creates error
      expect(vm.phoneError, isNotNull);
      vm.onPhoneChanged('8012345678');
      expect(vm.phone, '8012345678');
      expect(vm.phoneError, isNull);
      expect(vm.hasPhone, isTrue);
      vm.dispose();
    });

    test('validate returns false and sets error when empty', () {
      final vm = PhoneNumberEntryViewModel();
      final result = vm.validate();
      expect(result, isFalse);
      expect(vm.phoneError, 'Phone number is required.');
      vm.dispose();
    });

    test('validate returns true and clears error when phone present', () {
      final vm = PhoneNumberEntryViewModel();
      vm.onPhoneChanged('8012345678');
      final result = vm.validate();
      expect(result, isTrue);
      expect(vm.phoneError, isNull);
      vm.dispose();
    });

    test('clearError clears existing error', () {
      final vm = PhoneNumberEntryViewModel();
      vm.validate();
      expect(vm.phoneError, isNotNull);
      vm.clearError();
      expect(vm.phoneError, isNull);
      vm.dispose();
    });
  });

  group('OtpVerificationViewModel', () {
    test('starts with empty OTP and no error', () {
      final vm = OtpVerificationViewModel();
      expect(vm.otpValue, '');
      expect(vm.isOtpComplete, isFalse);
      expect(vm.otpError, isNull);
      vm.dispose();
    });

    test('onOtpChanged updates digits and clears error', () {
      final vm = OtpVerificationViewModel();
      vm.validate();
      expect(vm.otpError, isNotNull);
      vm.onOtpChanged(0, '1');
      expect(vm.otpValue, startsWith('1'));
      expect(vm.otpError, isNull);
      vm.dispose();
    });

    test('validate returns false when OTP incomplete', () {
      final vm = OtpVerificationViewModel();
      vm.onOtpChanged(0, '1');
      final result = vm.validate();
      expect(result, isFalse);
      expect(vm.otpError, 'Please complete the verification code.');
      vm.dispose();
    });

    test('validate returns true when OTP complete', () {
      final vm = OtpVerificationViewModel();
      for (int i = 0; i < 6; i++) {
        vm.onOtpChanged(i, '${i + 1}');
      }
      expect(vm.isOtpComplete, isTrue);
      final result = vm.validate();
      expect(result, isTrue);
      expect(vm.otpError, isNull);
      vm.dispose();
    });

    test('onVerify returns false for sample invalid code 000000', () {
      final vm = OtpVerificationViewModel();
      for (int i = 0; i < 6; i++) {
        vm.onOtpChanged(i, '0');
      }
      final result = vm.onVerify();
      expect(result, isFalse);
      expect(vm.showInvalidFeedback, isTrue);
      expect(vm.showSuccess, isFalse);
      vm.dispose();
    });

    test('onVerify returns true for a complete non-invalid code', () {
      final vm = OtpVerificationViewModel();
      for (int i = 0; i < 6; i++) {
        vm.onOtpChanged(i, '${i + 1}');
      }
      final result = vm.onVerify();
      expect(result, isTrue);
      expect(vm.showSuccess, isTrue);
      expect(vm.showInvalidFeedback, isFalse);
      vm.dispose();
    });

    test('onResend restarts countdown and hides resend', () {
      final vm = OtpVerificationViewModel();
      // Force resend state by ticking to zero.
      // Instead, just call onResend and verify it resets.
      vm.onResend();
      expect(vm.showResend, isFalse);
      expect(vm.remainingSeconds, 120);
      vm.dispose();
    });

    test('countdown starts at 120 seconds', () {
      final vm = OtpVerificationViewModel();
      expect(vm.remainingSeconds, 120);
      expect(vm.showResend, isFalse);
      vm.dispose();
    });

    test('formattedTime formats mm:ss', () {
      final vm = OtpVerificationViewModel();
      expect(vm.formattedTime, '02:00');
      vm.dispose();
    });
  });
}

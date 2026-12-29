import 'dart:async';

import 'package:flutter/foundation.dart';

/// ViewModel for the OTP verification form.
///
/// Owns the OTP entry state, client-side validation, and the temporary local
/// resend countdown. The view binds to this ViewModel through Provider and
/// remains responsible for presentation only. No real OTP delivery, OTP
/// verification, or authentication session is created here.
///
/// The countdown duration and resend behaviour are the confirmed mock values
/// from the approved authentication requirements (001.004): a two-minute
/// (120-second) countdown with the Resend Code action available when it
/// reaches zero.
class OtpVerificationViewModel extends ChangeNotifier {
  static const int _otpLength = 6;
  static const int _countdownSeconds = 120;

  final List<String> _otpDigits = List.filled(_otpLength, '');
  String? _otpError;

  int _remainingSeconds = _countdownSeconds;
  Timer? _timer;
  bool _showResend = false;
  bool _showInvalidFeedback = false;
  bool _showSuccess = false;

  String? get otpError => _otpError;
  bool get showInvalidFeedback => _showInvalidFeedback;
  bool get showSuccess => _showSuccess;
  bool get showResend => _showResend;
  int get remainingSeconds => _remainingSeconds;

  /// The joined OTP value across all six positions.
  String get otpValue => _otpDigits.join();

  /// Whether all six OTP positions are filled.
  bool get isOtpComplete => _otpDigits.every((digit) => digit.isNotEmpty);

  OtpVerificationViewModel() {
    _startCountdown();
  }

  void onOtpChanged(int index, String value) {
    if (index < 0 || index >= _otpLength) {
      return;
    }
    _otpDigits[index] = value;
    if (_otpError != null) {
      _otpError = null;
    }
    notifyListeners();
  }

  /// Validates that the OTP is complete. Returns true when valid.
  ///
  /// Validation is client-side only and is not represented as server-side
  /// OTP verification.
  bool validate() {
    if (!isOtpComplete) {
      _otpError = 'Please complete the verification code.';
      _showInvalidFeedback = false;
      _showSuccess = false;
      notifyListeners();
      return false;
    }
    _otpError = null;
    _showInvalidFeedback = false;
    notifyListeners();
    return true;
  }

  /// Handles the Verify action.
  ///
  /// Returns true when the success presentation path was taken (any complete
  /// OTP other than the sample invalid code "000000"). The view owns any
  /// navigation that follows a successful mock presentation.
  ///
  /// No real OTP verification is performed.
  bool onVerify() {
    if (!validate()) {
      return false;
    }
    if (otpValue == '000000') {
      _showInvalidFeedback = true;
      _showSuccess = false;
      notifyListeners();
      return false;
    }
    _showInvalidFeedback = false;
    _showSuccess = true;
    notifyListeners();
    return true;
  }

  void _startCountdown() {
    _timer?.cancel();
    _remainingSeconds = _countdownSeconds;
    _showResend = false;
    notifyListeners();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 0) {
        timer.cancel();
        _showResend = true;
        notifyListeners();
      } else {
        _remainingSeconds--;
        notifyListeners();
      }
    });
  }

  /// Restarts the resend countdown (Resend Code action).
  void onResend() {
    _startCountdown();
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  String get formattedTime => _formatTime(_remainingSeconds);

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

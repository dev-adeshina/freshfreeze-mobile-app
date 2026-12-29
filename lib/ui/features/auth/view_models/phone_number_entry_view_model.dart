import 'package:flutter/foundation.dart';

/// ViewModel for the phone-number entry form.
///
/// Owns the phone-number form state and client-side validation logic. The
/// view binds to this ViewModel through Provider and remains responsible for
/// presentation only. No real authentication, OTP delivery, or backend
/// interaction is performed here.
class PhoneNumberEntryViewModel extends ChangeNotifier {
  String _phone = '';
  String? _phoneError;

  String get phone => _phone;
  String? get phoneError => _phoneError;

  /// Whether a phone number has been entered.
  bool get hasPhone => _phone.trim().isNotEmpty;

  /// Whether the continue action is currently enabled.
  bool get canContinue => hasPhone;

  void onPhoneChanged(String value) {
    _phone = value;
    if (_phoneError != null) {
      _phoneError = null;
    }
    notifyListeners();
  }

  /// Validates that the phone number is present. Returns true when valid.
  ///
  /// Validation is client-side only and is not represented as server-side
  /// phone-number verification.
  bool validate() {
    if (_phone.trim().isEmpty) {
      _phoneError = 'Phone number is required.';
      notifyListeners();
      return false;
    }
    _phoneError = null;
    notifyListeners();
    return true;
  }

  void clearError() {
    if (_phoneError != null) {
      _phoneError = null;
      notifyListeners();
    }
  }
}

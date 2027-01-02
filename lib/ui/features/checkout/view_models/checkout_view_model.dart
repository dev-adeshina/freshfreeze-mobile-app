import 'package:flutter/foundation.dart';

enum CheckoutStatus { idle, validating, submitting, success, failure }

class CheckoutViewModel extends ChangeNotifier {
  bool isAuthenticated = false;
  bool cartValid = false;
  bool hasAddress = false;
  bool hasActiveZone = false;
  bool hasDeliveryWindow = false;

  List<String> deliveryWindows = const [];
  String? selectedWindow;
  double? deliveryFee;

  CheckoutStatus status = CheckoutStatus.idle;
  String? failureMessage;
  String? paymentInstructions;

  bool get canProceed =>
      isAuthenticated && cartValid && hasAddress && hasActiveZone && hasDeliveryWindow;

  void setEligibility({
    required bool isAuthenticated,
    required bool cartValid,
    required bool hasAddress,
    required bool hasActiveZone,
    required bool hasDeliveryWindow,
  }) {
    this.isAuthenticated = isAuthenticated;
    this.cartValid = cartValid;
    this.hasAddress = hasAddress;
    this.hasActiveZone = hasActiveZone;
    this.hasDeliveryWindow = hasDeliveryWindow;
    notifyListeners();
  }

  void setDeliveryOptions({required List<String> windows, double? fee}) {
    deliveryWindows = List<String>.unmodifiable(windows);
    deliveryFee = fee;
    if (selectedWindow != null && !deliveryWindows.contains(selectedWindow)) {
      selectedWindow = null;
    }
    notifyListeners();
  }

  void selectWindow(String? window) {
    selectedWindow = window;
    notifyListeners();
  }

  void startValidation() {
    status = CheckoutStatus.validating;
    notifyListeners();
  }

  void startSubmission() {
    status = CheckoutStatus.submitting;
    failureMessage = null;
    notifyListeners();
  }

  void markSuccess({String? paymentInstructions}) {
    status = CheckoutStatus.success;
    this.paymentInstructions = paymentInstructions;
    failureMessage = null;
    notifyListeners();
  }

  void markFailure(String message) {
    status = CheckoutStatus.failure;
    failureMessage = message;
    notifyListeners();
  }

  void reset() {
    status = CheckoutStatus.idle;
    failureMessage = null;
    paymentInstructions = null;
    notifyListeners();
  }
}

import 'package:flutter/foundation.dart';

class ProfileFormViewModel extends ChangeNotifier {
  String name = '';
  String? email;
  final String phone;

  ProfileFormViewModel({required this.phone});

  String? nameError;
  String? emailError;

  bool validate() {
    nameError = name.trim().isEmpty
        ? 'Name is required'
        : (name.length > 100 ? 'Name must be at most 100 characters' : null);
    if (email != null && email!.isNotEmpty && email!.length > 255) {
      emailError = 'Email must be at most 255 characters';
    } else {
      emailError = null;
    }
    notifyListeners();
    return nameError == null && emailError == null;
  }

  void setName(String v) {
    name = v;
    notifyListeners();
  }

  void setEmail(String? v) {
    email = v;
    notifyListeners();
  }
}

class AddressFormViewModel extends ChangeNotifier {
  String label = '';
  String street = '';
  String city = '';
  String state = '';
  String? deliveryZone;
  String? landmark;
  String? notes;
  bool isDefault = false;
  List<String> zoneOptions = const [];

  String? labelError;
  String? streetError;
  String? cityError;
  String? stateError;
  String? zoneError;

  bool get deliveryAvailable => zoneOptions.isNotEmpty;

  void setZoneOptions(List<String> options) {
    zoneOptions = List<String>.unmodifiable(options);
    if (deliveryZone != null && !zoneOptions.contains(deliveryZone)) {
      deliveryZone = null;
    }
    notifyListeners();
  }

  void setLabel(String v) {
    label = v;
    notifyListeners();
  }

  void setStreet(String v) {
    street = v;
    notifyListeners();
  }

  void setCity(String v) {
    city = v;
    notifyListeners();
  }

  void setState(String v) {
    state = v;
    notifyListeners();
  }

  void setDeliveryZone(String? v) {
    deliveryZone = v;
    notifyListeners();
  }

  void setLandmark(String? v) {
    landmark = v;
    notifyListeners();
  }

  void setNotes(String? v) {
    notes = v;
    notifyListeners();
  }

  void setIsDefault(bool v) {
    isDefault = v;
    notifyListeners();
  }

  bool validate() {
    labelError = label.trim().isEmpty
        ? 'Label is required'
        : (label.length > 60 ? 'Label must be at most 60 characters' : null);
    streetError = street.trim().isEmpty
        ? 'Street is required'
        : (street.length > 255 ? 'Street must be at most 255 characters' : null);
    cityError = city.trim().isEmpty
        ? 'City is required'
        : (city.length > 100 ? 'City must be at most 100 characters' : null);
    stateError = state.trim().isEmpty
        ? 'State is required'
        : (state.length > 100 ? 'State must be at most 100 characters' : null);
    if (!deliveryAvailable) {
      zoneError = 'Delivery unavailable';
    } else if (deliveryZone == null || deliveryZone!.isEmpty) {
      zoneError = 'Delivery zone is required';
    } else {
      zoneError = null;
    }
    if (landmark != null && landmark!.length > 255) {
      // store as field-level via landmarkError? simplified
    }
    if (notes != null && notes!.length > 1000) {
      // simplified
    }
    notifyListeners();
    return labelError == null &&
        streetError == null &&
        cityError == null &&
        stateError == null &&
        zoneError == null;
  }
}

import 'package:flutter/foundation.dart';

class QuotationFormViewModel extends ChangeNotifier {
  static const int subjectMin = 3;
  static const int subjectMax = 150;
  static const int requestDetailsMin = 10;
  static const int requestDetailsMax = 2000;

  String subject = '';
  String requestDetails = '';

  String? subjectError;
  String? requestDetailsError;

  bool _submitted = false;

  bool get canSubmit => validate();

  void setSubject(String v) {
    subject = v;
    notifyListeners();
  }

  void setRequestDetails(String v) {
    requestDetails = v;
    notifyListeners();
  }

  bool validate() {
    subjectError = subject.trim().isEmpty
        ? 'Subject is required'
        : (subject.length < subjectMin
            ? 'Subject must be at least $subjectMin characters'
            : (subject.length > subjectMax
                ? 'Subject must be at most $subjectMax characters'
                : null));
    requestDetailsError = requestDetails.trim().isEmpty
        ? 'Request details are required'
        : (requestDetails.length < requestDetailsMin
            ? 'Request details must be at least $requestDetailsMin characters'
            : (requestDetails.length > requestDetailsMax
                ? 'Request details must be at most $requestDetailsMax characters'
                : null));
    _submitted = subjectError == null && requestDetailsError == null;
    notifyListeners();
    return _submitted;
  }
}

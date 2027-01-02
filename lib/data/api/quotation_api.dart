import 'api_client.dart';

class QuotationApi {
  QuotationApi(this._client);

  final ApiClient _client;

  static const int subjectMin = 3;
  static const int subjectMax = 150;
  static const int requestDetailsMin = 10;
  static const int requestDetailsMax = 2000;

  Future<Map<String, dynamic>> fetchQuotations() async =>
      await _client.get('customer/quotation-requests') as Map<String, dynamic>;

  Future<Map<String, dynamic>> createQuotation({
    required String subject,
    required String requestDetails,
  }) async {
    _validate(subject, requestDetails);
    // Customer identity is derived from the authenticated session.
    return await _client.post('customer/quotation-requests', body: {
      'subject': subject,
      'request_details': requestDetails,
    }) as Map<String, dynamic>;
  }

  static void _validate(String subject, String requestDetails) {
    if (subject.length < subjectMin || subject.length > subjectMax) {
      throw ArgumentError('subject must be 3..150 characters');
    }
    if (requestDetails.length < requestDetailsMin || requestDetails.length > requestDetailsMax) {
      throw ArgumentError('request_details must be 10..2000 characters');
    }
  }
}

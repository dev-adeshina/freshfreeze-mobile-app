import '../api/quotation_api.dart';
import '../models/quotation_request.dart';

class QuotationRepository {
  QuotationRepository(this._api);

  final QuotationApi _api;

  Future<List<QuotationRequest>> quotations() async {
    final result = await _api.fetchQuotations();
    final data = result['data'] is List ? result['data'] as List : const [];
    return data.whereType<Map<String, dynamic>>().map(QuotationRequest.fromJson).toList();
  }

  Future<QuotationRequest> create({
    required String subject,
    required String requestDetails,
  }) async {
    final result = await _api.createQuotation(subject: subject, requestDetails: requestDetails);
    final data = result['data'] is Map ? result['data'] as Map<String, dynamic> : result;
    return QuotationRequest.fromJson(data);
  }
}

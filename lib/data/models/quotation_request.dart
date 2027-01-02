class QuotationStatus { const QuotationStatus(); static const pending = 'pending'; static const reviewed = 'reviewed'; static const declined = 'declined'; }

class QuotationRequest {
  const QuotationRequest({
    required this.id,
    required this.subject,
    required this.requestDetails,
    required this.status,
    this.reviewNotes,
  });

  final String id;
  final String subject;
  final String requestDetails;
  final String status;
  final String? reviewNotes;

  factory QuotationRequest.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map ? json['data'] as Map<String, dynamic> : json;
    return QuotationRequest(
      id: (data['id'] ?? '').toString(),
      subject: (data['subject'] ?? '').toString(),
      requestDetails: (data['request_details'] ?? '').toString(),
      status: (data['status'] ?? QuotationStatus.pending).toString(),
      reviewNotes: data['review_notes']?.toString(),
    );
  }
}

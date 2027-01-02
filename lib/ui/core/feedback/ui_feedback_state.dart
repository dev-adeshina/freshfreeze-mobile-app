enum UiFeedbackStatus {
  initial,
  loading,
  refreshing,
  populated,
  empty,
  noResults,
  validation,
  recoverableError,
  blockingError,
}

class UiFeedbackState {
  const UiFeedbackState({this.status = UiFeedbackStatus.initial, this.message});

  final UiFeedbackStatus status;
  final String? message;

  bool get isLoading =>
      status == UiFeedbackStatus.loading || status == UiFeedbackStatus.refreshing;
  bool get isPopulated => status == UiFeedbackStatus.populated;
  bool get isEmpty =>
      status == UiFeedbackStatus.empty || status == UiFeedbackStatus.noResults;
  bool get hasError => status == UiFeedbackStatus.recoverableError ||
      status == UiFeedbackStatus.blockingError;

  UiFeedbackState copyWith({
    UiFeedbackStatus? status,
    String? message,
    bool clearMessage = false,
  }) {
    return UiFeedbackState(
      status: status ?? this.status,
      message: clearMessage ? null : (message ?? this.message),
    );
  }
}

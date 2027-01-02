sealed class ApiFeedbackError {
  const ApiFeedbackError();
}

class ApiValidationFeedback extends ApiFeedbackError {
  const ApiValidationFeedback(this.message, this.errors);
  final String message;
  final Map<String, List<String>> errors;
}

class ApiUnauthenticatedFeedback extends ApiFeedbackError {
  const ApiUnauthenticatedFeedback();
}

class ApiForbiddenFeedback extends ApiFeedbackError {
  const ApiForbiddenFeedback();
}

class ApiNotFoundFeedback extends ApiFeedbackError {
  const ApiNotFoundFeedback();
}

class ApiRateLimitedFeedback extends ApiFeedbackError {
  const ApiRateLimitedFeedback();
}

class ApiUnavailableFeedback extends ApiFeedbackError {
  const ApiUnavailableFeedback();
}

class ApiUnknownFeedback extends ApiFeedbackError {
  const ApiUnknownFeedback();
}

ApiFeedbackError mapApiResponse(int statusCode, {String? message}) {
  switch (statusCode) {
    case 422:
      return ApiValidationFeedback(message ?? 'Please check the form.', const {});
    case 401:
      return const ApiUnauthenticatedFeedback();
    case 403:
      return const ApiForbiddenFeedback();
    case 404:
      return const ApiNotFoundFeedback();
    case 429:
      return const ApiRateLimitedFeedback();
    case 503:
      return const ApiUnavailableFeedback();
    default:
      return ApiUnknownFeedback();
  }
}

/// Returns only safe user-facing text; never stack traces or credentials.
String userFacingMessage(ApiFeedbackError error) {
  if (error is ApiValidationFeedback) return error.message;
  if (error is ApiUnauthenticatedFeedback) return 'Please sign in again.';
  if (error is ApiForbiddenFeedback) return 'You do not have permission to perform this action.';
  if (error is ApiNotFoundFeedback) return 'The requested item was not found.';
  if (error is ApiRateLimitedFeedback) return 'Too many requests. Please try again shortly.';
  if (error is ApiUnavailableFeedback) return 'Service unavailable. Please try again later.';
  return 'Something went wrong. Please try again.';
}

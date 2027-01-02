/// Typed application failures mapped from HTTP responses.
sealed class ApiFailure implements Exception {
  const ApiFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

class ApiValidationFailure extends ApiFailure {
  const ApiValidationFailure(super.message, this.errors);
  final Map<String, List<String>> errors;
}

class ApiUnauthorizedFailure extends ApiFailure {
  const ApiUnauthorizedFailure([super.message = 'Please sign in again.']);
}

class ApiForbiddenFailure extends ApiFailure {
  const ApiForbiddenFailure([super.message = 'You do not have permission to perform this action.']);
}

class ApiNotFoundFailure extends ApiFailure {
  const ApiNotFoundFailure([super.message = 'The requested item was not found.']);
}

class ApiRateLimitedFailure extends ApiFailure {
  const ApiRateLimitedFailure([super.message = 'Too many requests. Please try again shortly.']);
}

class ApiUnavailableFailure extends ApiFailure {
  const ApiUnavailableFailure([super.message = 'Service unavailable. Please try again later.']);
}

class ApiTimeoutFailure extends ApiFailure {
  const ApiTimeoutFailure([super.message = 'The request timed out. Please try again.']);
}

class ApiNetworkFailure extends ApiFailure {
  const ApiNetworkFailure([super.message = 'Network error. Please check your connection.']);
}

class ApiUnknownFailure extends ApiFailure {
  const ApiUnknownFailure([super.message = 'Something went wrong. Please try again.']);
}

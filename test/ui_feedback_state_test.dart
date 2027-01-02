import 'package:flutter_test/flutter_test.dart';

import 'package:freshfreeze/ui/core/feedback/api_error_mapper.dart';
import 'package:freshfreeze/ui/core/feedback/ui_feedback_state.dart';

void main() {
  test('UiFeedbackState states', () {
    expect(const UiFeedbackState().isLoading, isFalse);
    expect(const UiFeedbackState(status: UiFeedbackStatus.loading).isLoading, isTrue);
    expect(const UiFeedbackState(status: UiFeedbackStatus.empty).isEmpty, isTrue);
    expect(const UiFeedbackState(status: UiFeedbackStatus.noResults).isEmpty, isTrue);
    expect(const UiFeedbackState(status: UiFeedbackStatus.blockingError).hasError, isTrue);
  });

  test('maps HTTP codes distinctly', () {
    expect(mapApiResponse(422, message: 'bad'), isA<ApiValidationFeedback>());
    expect(mapApiResponse(401), isA<ApiUnauthenticatedFeedback>());
    expect(mapApiResponse(403), isA<ApiForbiddenFeedback>());
    expect(mapApiResponse(404), isA<ApiNotFoundFeedback>());
    expect(mapApiResponse(429), isA<ApiRateLimitedFeedback>());
    expect(mapApiResponse(503), isA<ApiUnavailableFeedback>());
    expect(mapApiResponse(500), isA<ApiUnknownFeedback>());
  });

  test('user facing message never leaks internals', () {
    expect(userFacingMessage(const ApiUnknownFeedback()), contains('try again'));
    expect(userFacingMessage(const ApiUnauthenticatedFeedback()), contains('sign in'));
  });
}

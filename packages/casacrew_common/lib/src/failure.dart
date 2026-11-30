abstract class CasacrewError<T> implements Exception {
  final String message;
  final String? code;
  final T? failures;

  const CasacrewError(this.message, {this.code, this.failures});
}

class NoInternetConnectionError extends CasacrewError<dynamic> {
  const NoInternetConnectionError()
    : super('No internet connection', code: 'no_internet');
}

class SessionExpiredError extends CasacrewError<dynamic> {
  const SessionExpiredError()
    : super('Session expired', code: 'session_expired');
}

class NoInvitation extends CasacrewError<dynamic> {
  const NoInvitation([String? message])
    : super(
        message ?? 'No active invitation or organization membership found.',
        code: 'no_invitation',
      );
}

class GenericError extends CasacrewError<dynamic> {
  const GenericError([String? message, String? code])
    : super(
        message ?? 'An unexpected error occurred',
        code: code ?? 'generic_error',
      );
}

class NotFoundError extends CasacrewError<dynamic> {
  const NotFoundError([String? message])
    : super(message ?? 'Resource not found', code: 'not_found');
}

class MultiValidationFailure extends CasacrewError<List<CasacrewError>> {
  MultiValidationFailure(List<CasacrewError> failures)
    : super(
        'Multiple validation failures occurred',
        code: 'validation_list_error',
        failures: failures,
      );
}

class AuthTokenExpiredException implements Exception {}

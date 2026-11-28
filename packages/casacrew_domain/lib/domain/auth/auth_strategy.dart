import '../models/user_session.dart';

/// Strategy contract for provider-specific authentication flows.
abstract interface class AuthStrategy {
  /// Executes the authentication flow and returns the [UserSession].
  Future<UserSession> authenticate();
}

/// Domain factory to build [AuthStrategy] instances without exposing `casacrew_data`.
abstract interface class AuthStrategyFactory {
  AuthStrategy emailPassword({
    required String email,
    required String password,
  });

  AuthStrategy google({
    String? idToken,
    String? accessToken,
  });
}


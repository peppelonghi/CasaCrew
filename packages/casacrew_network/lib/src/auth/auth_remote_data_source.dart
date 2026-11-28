import 'auth_session_dto.dart';

/// Polymorphic remote authentication strategy executed by [AuthRemoteDataSource].
abstract interface class RemoteAuthStrategy {
  Future<AuthSessionDto> execute(covariant Object client);
}

/// Provider-agnostic contract for remote authentication operations.
///
/// Isolates the backend SDK (e.g. Supabase, Firebase, custom REST API) from
/// `casacrew_data` and upper layers.
abstract interface class AuthRemoteDataSource {
  Future<AuthSessionDto> signIn(RemoteAuthStrategy strategy);

  Future<AuthSessionDto?> signUp({
    required String email,
    required String password,
    String? fullName,
  });

  Future<void> resetPassword(String email);

  Future<void> signOut();

  Future<bool> claimAndCheckAccess();

  AuthSessionDto? get currentSession;

  Stream<AuthSessionDto?> watchSession();
}

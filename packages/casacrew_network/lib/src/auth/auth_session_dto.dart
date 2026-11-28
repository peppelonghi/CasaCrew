/// Provider-agnostic DTO representing an authenticated session from a remote source.
class AuthSessionDto {
  final String userId;
  final String? email;
  final String? fullName;
  final String provider;

  const AuthSessionDto({
    required this.userId,
    this.email,
    this.fullName,
    required this.provider,
  });
}

/// Provider-agnostic exception thrown by [AuthRemoteDataSource].
class AuthRemoteException implements Exception {
  final String message;

  const AuthRemoteException(this.message);

  @override
  String toString() => message;
}

/// Thrown when the authenticated user has no pending invitation or membership.
class NoInvitationException extends AuthRemoteException {
  const NoInvitationException([
    super.message = 'No active invitation or organization membership found.',
  ]);
}

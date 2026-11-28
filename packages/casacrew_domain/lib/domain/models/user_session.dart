/// Supported authentication providers.
enum AuthProviderType { emailPassword, google }

/// Authenticated user session domain model.
class UserSession {
  final String userId;
  final String? email;
  final String? fullName;
  final AuthProviderType provider;

  const UserSession({
    required this.userId,
    this.email,
    this.fullName,
    required this.provider,
  });
}

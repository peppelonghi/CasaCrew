import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';

/// Maps a remote [AuthSessionDto] to a domain [UserSession].
UserSession mapAuthSessionDtoToDomain(AuthSessionDto dto) {
  final provider = switch (dto.provider) {
    'google' => AuthProviderType.google,
    _ => AuthProviderType.emailPassword,
  };

  return UserSession(
    userId: dto.userId,
    email: dto.email,
    fullName: dto.fullName,
    provider: provider,
  );
}

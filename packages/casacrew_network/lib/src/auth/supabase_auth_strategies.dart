import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth_remote_data_source.dart';
import 'auth_session_dto.dart';
import 'google_native_login_client.dart';

/// Maps a Supabase [User] to a provider-agnostic [AuthSessionDto].
AuthSessionDto mapSupabaseUserToDto(
  User user, {
  String? overrideProvider,
}) {
  final provider =
      overrideProvider ?? (user.appMetadata['provider'] as String?) ?? 'email';
  return AuthSessionDto(
    userId: user.id,
    email: user.email,
    fullName: user.userMetadata?['full_name'] as String?,
    provider: provider,
  );
}

/// Supabase email & password strategy.
class SupabaseEmailAuthStrategy implements RemoteAuthStrategy {
  final String email;
  final String password;

  const SupabaseEmailAuthStrategy({
    required this.email,
    required this.password,
  });

  @override
  Future<AuthSessionDto> execute(SupabaseClient client) async {
    final response = await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
    final user = response.user;
    if (user == null) {
      throw const AuthRemoteException('No user returned by signIn.');
    }
    return mapSupabaseUserToDto(user, overrideProvider: 'email');
  }
}

/// Supabase Google authentication strategy (native ID token or OAuth).
class SupabaseGoogleAuthStrategy implements RemoteAuthStrategy {
  final String? idToken;
  final String? accessToken;
  final GoogleNativeLoginClient? nativeLoginClient;

  const SupabaseGoogleAuthStrategy({
    this.idToken,
    this.accessToken,
    this.nativeLoginClient,
  });

  @override
  Future<AuthSessionDto> execute(SupabaseClient client) async {
    var resolvedIdToken = idToken;
    var resolvedAccessToken = accessToken;

    if ((resolvedIdToken == null || resolvedIdToken.isEmpty) &&
        !kIsWeb &&
        nativeLoginClient != null) {
      final tokens = await nativeLoginClient!.authenticate();
      if (tokens == null) {
        throw const AuthRemoteException('Accesso con Google annullato.');
      }
      resolvedIdToken = tokens.idToken;
      resolvedAccessToken = tokens.accessToken;
    }

    if (resolvedIdToken != null && resolvedIdToken.isNotEmpty) {
      final response = await client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: resolvedIdToken,
        accessToken: resolvedAccessToken,
      );
      final user = response.user;
      if (user == null) {
        throw const AuthRemoteException('No user returned by Google signIn.');
      }
      return mapSupabaseUserToDto(user, overrideProvider: 'google');
    }

    final launched = await client.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: kIsWeb ? null : 'io.supabase.casacrew://login-callback',
    );
    if (!launched) {
      throw const AuthRemoteException('Could not launch Google OAuth flow.');
    }
    final currentUser = client.auth.currentUser;
    if (currentUser != null) {
      return mapSupabaseUserToDto(currentUser, overrideProvider: 'google');
    }

    try {
      final authState = await client.auth.onAuthStateChange
          .firstWhere((state) => state.session?.user != null)
          .timeout(const Duration(minutes: 2));
      return mapSupabaseUserToDto(
        authState.session!.user,
        overrideProvider: 'google',
      );
    } on TimeoutException {
      throw const AuthRemoteException(
        'Google sign-in timed out or was cancelled.',
      );
    }
  }
}

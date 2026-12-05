import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

import 'google_sign_in_initializer.dart';

/// Tokens returned by native Google Sign-In on mobile platforms.
class GoogleNativeTokens {
  const GoogleNativeTokens({required this.idToken, this.accessToken});

  final String idToken;
  final String? accessToken;
}

/// Performs interactive native Google authentication for app sign-in.
abstract class GoogleNativeLoginClient {
  /// Prompts the user to pick a Google account and returns an ID token
  /// (and optional access token), or `null` if the user cancelled.
  Future<GoogleNativeTokens?> authenticate();
}

@LazySingleton(as: GoogleNativeLoginClient)
class GoogleNativeLoginClientImpl implements GoogleNativeLoginClient {
  GoogleNativeLoginClientImpl(this._initializer);

  static const _loginScopes = ['email', 'profile'];

  final GoogleSignInInitializer _initializer;

  @override
  Future<GoogleNativeTokens?> authenticate() async {
    final googleSignIn = await _initializer.ensureInitialized();
    try {
      final account = await googleSignIn.authenticate(scopeHint: _loginScopes);
      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        return null;
      }
      final auth = await account.authorizationClient.authorizationForScopes(
        _loginScopes,
      );
      return GoogleNativeTokens(
        idToken: idToken,
        accessToken: auth?.accessToken,
      );
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled ||
          e.code == GoogleSignInExceptionCode.interrupted) {
        return null;
      }
      rethrow;
    }
  }
}

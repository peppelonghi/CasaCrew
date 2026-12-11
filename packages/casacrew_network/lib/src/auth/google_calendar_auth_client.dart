import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

import 'google_sign_in_initializer.dart';

/// OAuth scopes requested for Google Calendar access.
enum GoogleCalendarScope {
  readonly('https://www.googleapis.com/auth/calendar.readonly');

  const GoogleCalendarScope(this.uri);

  final String uri;
}

/// Handles client-side Google Calendar OAuth via `google_sign_in`.
abstract class GoogleCalendarAuthClient {
  /// Restores an existing authorized token silently, or returns `null` if the
  /// user has not connected Google Calendar yet.
  Future<String?> tryRestoreAccessToken();

  /// Prompts the user to connect Google Calendar and returns an access token,
  /// or `null` if the user cancelled the prompt.
  Future<String?> connectAndGetAccessToken();

  /// Disconnects the Google Calendar session on this device.
  Future<void> disconnect();
}

@LazySingleton(as: GoogleCalendarAuthClient)
class GoogleCalendarAuthClientImpl implements GoogleCalendarAuthClient {
  @factoryMethod
  GoogleCalendarAuthClientImpl.create(GoogleSignInInitializer initializer)
    : _initializer = initializer,
      _scopeUris = [GoogleCalendarScope.readonly.uri];

  GoogleCalendarAuthClientImpl({
    required GoogleSignIn googleSignIn,
    List<GoogleCalendarScope> scopes = const [GoogleCalendarScope.readonly],
    GoogleSignInInitializer? initializer,
  }) : _initializer = initializer ?? GoogleSignInInitializer(googleSignIn),
       _scopeUris = [for (final scope in scopes) scope.uri];

  final GoogleSignInInitializer _initializer;
  final List<String> _scopeUris;
  static const _tokenTtl = Duration(minutes: 50);

  String? _cachedToken;
  DateTime? _cachedTokenExpiresAt;

  void _cacheToken(String? token) {
    if (token == null || token.isEmpty) {
      _cachedToken = null;
      _cachedTokenExpiresAt = null;
      return;
    }
    _cachedToken = token;
    _cachedTokenExpiresAt = DateTime.now().add(_tokenTtl);
  }

  @override
  Future<String?> tryRestoreAccessToken() async {
    final expiresAt = _cachedTokenExpiresAt;
    if (_cachedToken != null &&
        expiresAt != null &&
        DateTime.now().isBefore(expiresAt)) {
      return _cachedToken;
    }
    final googleSignIn = await _initializer.ensureInitialized();
    final auth = await googleSignIn.authorizationClient.authorizationForScopes(
      _scopeUris,
    );
    _cacheToken(auth?.accessToken);
    return auth?.accessToken;
  }

  @override
  Future<String?> connectAndGetAccessToken() async {
    final googleSignIn = await _initializer.ensureInitialized();
    try {
      final auth = await googleSignIn.authorizationClient.authorizeScopes(
        _scopeUris,
      );
      _cacheToken(auth.accessToken);
      return auth.accessToken;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled ||
          e.code == GoogleSignInExceptionCode.interrupted) {
        return null;
      }
      rethrow;
    }
  }

  @override
  Future<void> disconnect() async {
    _cacheToken(null);
    final googleSignIn = await _initializer.ensureInitialized();
    await googleSignIn.disconnect();
  }
}

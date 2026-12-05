import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

import '../config/app_environment.dart';

/// Ensures [GoogleSignIn] is initialized once with the platform-appropriate
/// client IDs before any Google login or Calendar authorization runs.
@lazySingleton
class GoogleSignInInitializer {
  GoogleSignInInitializer(this._googleSignIn);

  final GoogleSignIn _googleSignIn;
  Future<void>? _initFuture;

  Future<GoogleSignIn> ensureInitialized() async {
    await (_initFuture ??= () async {
      final webClientId = AppEnvironment.googleCalendarWebClientId.trim();
      await _googleSignIn.initialize(
        clientId: _resolveClientId(),
        serverClientId: kIsWeb || webClientId.isEmpty ? null : webClientId,
      );
    }());
    return _googleSignIn;
  }

  String? _resolveClientId() {
    final raw = switch ((kIsWeb, defaultTargetPlatform)) {
      (true, _) => AppEnvironment.googleCalendarWebClientId,
      (false, TargetPlatform.iOS || TargetPlatform.macOS) =>
        AppEnvironment.googleCalendarClientId,
      _ => '',
    }.trim();
    return raw.isEmpty ? null : raw;
  }
}

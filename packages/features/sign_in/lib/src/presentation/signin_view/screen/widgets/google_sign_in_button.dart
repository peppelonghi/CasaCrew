import 'dart:async';

import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'google_sign_in_button_stub.dart'
    if (dart.library.js_interop) 'google_sign_in_button_web.dart';

/// Platform-adaptive Google sign-in button:
/// - On mobile, renders a [CrewButton] that triggers [onPressed].
/// - On Web, renders the official GIS button and emits the resulting `idToken`
///   via [onIdToken].
class GoogleSignInButton extends StatefulWidget {
  const GoogleSignInButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.onIdToken,
  });

  final String label;
  final VoidCallback onPressed;
  final ValueChanged<String> onIdToken;

  @override
  State<GoogleSignInButton> createState() => _GoogleSignInButtonState();
}

class _GoogleSignInButtonState extends State<GoogleSignInButton> {
  StreamSubscription<GoogleSignInAuthenticationEvent>? _sub;
  bool _webReady = false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _initWeb();
    }
  }

  Future<void> _initWeb() async {
    final googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize();
    _sub = googleSignIn.authenticationEvents.listen((event) {
      if (event is GoogleSignInAuthenticationEventSignIn) {
        final idToken = event.user.authentication.idToken;
        if (idToken != null && idToken.isNotEmpty) {
          widget.onIdToken(idToken);
        }
      }
    });
    if (mounted) {
      setState(() => _webReady = true);
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) {
      return CrewButton(
        label: widget.label,
        style: CrewButtonStyle.secondary,
        size: CrewButtonSize.large,
        icon: Icons.g_mobiledata,
        expand: true,
        onPressed: widget.onPressed,
      );
    }
    if (!_webReady) {
      return const SizedBox.shrink();
    }
    return Center(child: buildPlatformGoogleWebButton());
  }
}

import 'package:casacrew_core/casacrew_core.dart';

sealed class SplashIntent extends UiIntent {
  const SplashIntent();
}

/// Runs the startup work and navigates to the start destination.
class SplashStarted extends SplashIntent {
  const SplashStarted();
}

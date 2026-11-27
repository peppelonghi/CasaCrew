import 'dart:async';
import 'package:casacrew_navigation/casacrew_navigation.dart';

/// Bridges shared intent handling in [main.dart]
/// with the [MainShellViewModel] navigation flow.
///
/// Cold start: call [setPending] before the home screen is built,
/// then [MainShellViewModel] calls [consumePending] in its constructor.
///
/// Runtime: call [share] while the app is running,
/// [MainShellViewModel] listens to [stream].
abstract class PendingShareManager {
  /// Stream of share events arriving while the app is already running.
  Stream<NavigationArgs> get stream;

  /// Store a pending share for cold-start consumption.
  void setPending(NavigationArgs args);

  /// Consume the pending cold-start share (returns null if none).
  NavigationArgs? consumePending();

  /// Emit a share event at runtime (app already running).
  void share(NavigationArgs args);
}

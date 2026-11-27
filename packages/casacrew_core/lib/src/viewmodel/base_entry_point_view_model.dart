import 'package:flutter/foundation.dart';
import '../network/connectivity_service.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'base_view_model.dart';
import '../state/entry_point_state.dart';
import '../base/ui_event.dart';

/// Base class for feature entry-point ViewModels.
///
/// An entry point is the single gateway into a feature module — the Android
/// Activity equivalent. It receives raw [NavigationArgs], resolves them to
/// internal types, and immediately dispatches a [pushReplacement] to the
/// correct sub-route. Its screen renders nothing visible.
///
/// Subclasses implement only [resolveEntry]; all lifecycle boilerplate is here.
abstract class BaseEntryPointViewModel<E extends UiIntent>
    extends BaseViewModel<EntryPointState, E> {
  BaseEntryPointViewModel(
    NavigationArgs? initialArgs, [
    ConnectivityService? connectivityService,
  ]) : super(const EntryPointState(), connectivityService) {
    resolveEntry(initialArgs);
  }

  /// Called once in the constructor with the resolved incoming [args].
  /// Implementations emit exactly one [NavigationEffect] (pushReplacement or pop).
  @protected
  void resolveEntry(NavigationArgs? args);

  @override
  void registerIntents() {}
}

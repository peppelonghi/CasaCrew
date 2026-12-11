import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../../../routing/debug_coordinator.dart';
import '../event/debug_event.dart';
import '../uimodel/debug_state.dart';

class DebugViewModel
    extends BaseViewModel<UiState<DebugData>, DebugIntent> {
  final DebugCoordinator _coordinator;

  DebugViewModel(ConnectivityService connectivityService, this._coordinator)
    : super(
        const UiState<DebugData>(
          isLoading: false,
          data: DebugData(),
        ),
        connectivityService,
      ) {
    dispatch(const InitDebug());
  }

  @override
  void registerIntents() {
    onIntent<InitDebug>((event, emit) async {
      // TODO: load the feature's initial data.
    });
    onIntent<DebugNanoProbeRequested>(
      (_, _) => emitNavigation(
        NavigationEffect.push(_coordinator.getNanoProbeDestination()),
      ),
    );
  }
}

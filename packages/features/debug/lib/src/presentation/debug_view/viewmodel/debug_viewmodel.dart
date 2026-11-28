import 'package:casacrew_core/casacrew_core.dart';
import '../event/debug_event.dart';
import '../uimodel/debug_state.dart';

class DebugViewModel
    extends BaseViewModel<UiState<DebugData>, DebugIntent> {
  DebugViewModel(ConnectivityService connectivityService)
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
  }
}

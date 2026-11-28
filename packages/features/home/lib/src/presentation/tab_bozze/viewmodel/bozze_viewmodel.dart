import 'package:casacrew_core/casacrew_core.dart';
import '../event/bozze_event.dart';
import '../uimodel/bozze_state.dart';

class BozzeViewModel extends BaseViewModel<UiState<BozzeData>, BozzeIntent> {
  BozzeViewModel(ConnectivityService connectivityService)
    : super(
        const UiState<BozzeData>(isLoading: false, data: BozzeData()),
        connectivityService,
      ) {
    dispatch(const InitBozze());
  }

  @override
  void registerIntents() {
    onIntent<InitBozze>((event, emit) async {});
  }
}

import 'package:casacrew_core/casacrew_core.dart';
import '../event/home_event.dart';
import '../uimodel/home_state.dart';

class HomeViewModel
    extends BaseViewModel<UiState<HomeData>, HomeIntent> {
  HomeViewModel(ConnectivityService connectivityService)
    : super(
        const UiState<HomeData>(
          isLoading: false,
          data: HomeData(),
        ),
        connectivityService,
      ) {
    dispatch(const InitHome());
  }

  @override
  void registerIntents() {
    onIntent<InitHome>((event, emit) async {
      // TODO: load the feature's initial data.
    });
  }
}

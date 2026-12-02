import 'package:casacrew_core/casacrew_core.dart';
import '../event/profile_event.dart';
import '../uimodel/profile_state.dart';

class ProfileViewModel
    extends BaseViewModel<UiState<ProfileData>, ProfileIntent> {
  ProfileViewModel(ConnectivityService connectivityService)
    : super(
        const UiState<ProfileData>(
          isLoading: false,
          data: ProfileData(),
        ),
        connectivityService,
      ) {
    dispatch(const InitProfile());
  }

  @override
  void registerIntents() {
    onIntent<InitProfile>((event, emit) async {
      // TODO: load the feature's initial data.
    });
  }
}

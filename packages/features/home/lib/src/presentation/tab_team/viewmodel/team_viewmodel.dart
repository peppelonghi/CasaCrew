import 'package:casacrew_core/casacrew_core.dart';
import '../event/team_event.dart';
import '../uimodel/team_state.dart';

class TeamViewModel extends BaseViewModel<UiState<TeamData>, TeamIntent> {
  TeamViewModel(ConnectivityService connectivityService)
    : super(
        const UiState<TeamData>(isLoading: false, data: TeamData()),
        connectivityService,
      ) {
    dispatch(const InitTeam());
  }

  @override
  void registerIntents() {
    onIntent<InitTeam>((event, emit) async {});
  }
}

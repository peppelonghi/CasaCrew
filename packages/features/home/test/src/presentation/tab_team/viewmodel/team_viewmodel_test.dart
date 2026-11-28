import 'package:casacrew_home/src/presentation/tab_team/viewmodel/team_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class TeamViewModelTest extends ViewModelTest<TeamViewModel> {
  late MockConnectivityService connectivity;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
  }

  @override
  TeamViewModel createViewModel() => TeamViewModel(connectivity);

  @override
  void tests() {
    test('InitTeam lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });
  }
}

void main() => TeamViewModelTest().run();

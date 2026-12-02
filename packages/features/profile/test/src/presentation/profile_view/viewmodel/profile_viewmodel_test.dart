import 'package:casacrew_profile/src/presentation/profile_view/viewmodel/profile_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

// Un test per ogni intent. Mock (mocktail) per repository/data source, modelli
// di dominio veri; verify(...).called(n) solo se la chiamata è il comportamento
// da provare.
class ProfileViewModelTest extends ViewModelTest<ProfileViewModel> {
  late MockConnectivityService connectivity;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
  }

  @override
  ProfileViewModel createViewModel() => ProfileViewModel(connectivity);

  @override
  void tests() {
    test('InitProfile lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });
  }
}

void main() => ProfileViewModelTest().run();

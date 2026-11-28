import 'package:casacrew_debug/src/presentation/debug_view/viewmodel/debug_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

// Un test per ogni intent. Mock (mocktail) per repository/data source, modelli
// di dominio veri; verify(...).called(n) solo se la chiamata è il comportamento
// da provare.
class DebugViewModelTest extends ViewModelTest<DebugViewModel> {
  late MockConnectivityService connectivity;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
  }

  @override
  DebugViewModel createViewModel() => DebugViewModel(connectivity);

  @override
  void tests() {
    test('InitDebug lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });
  }
}

void main() => DebugViewModelTest().run();

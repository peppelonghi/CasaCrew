import 'package:casacrew_home/src/presentation/tab_bozze/viewmodel/bozze_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class BozzeViewModelTest extends ViewModelTest<BozzeViewModel> {
  late MockConnectivityService connectivity;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
  }

  @override
  BozzeViewModel createViewModel() => BozzeViewModel(connectivity);

  @override
  void tests() {
    test('InitBozze lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });
  }
}

void main() => BozzeViewModelTest().run();

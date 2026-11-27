import 'package:flutter/widgets.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_splash/casacrew_splash.dart';
import 'package:casacrew_splash/src/presentation/splash_view/viewmodel/splash_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockSplashCoordinator extends Mock implements SplashCoordinator {}

class SplashViewModelTest extends ViewModelTest<SplashViewModel> {
  late MockSplashCoordinator coordinator;
  late MockConnectivityService connectivity;

  final startDestination = GraphNode(
    path: '/start',
    builder: (_, _) => const SizedBox.shrink(),
  );

  @override
  void setUpEach() {
    coordinator = MockSplashCoordinator();
    connectivity = MockConnectivityService();
    when(() => coordinator.getStartDestination()).thenReturn(startDestination);
  }

  @override
  SplashViewModel createViewModel() => SplashViewModel(
    coordinator: coordinator,
    connectivityService: connectivity,
  );

  @override
  void tests() {
    test('SplashStarted porta alla destinazione di avvio del coordinator', () {
      // Il ritardo di avvio è simulato: fakeAsync fa scorrere il tempo.
      fakeAsync((async) {
        final effects = <UiEffect>[];
        vm.uiEvents.listen(effects.add);

        async.elapse(const Duration(seconds: 2));

        final effect = effects.single as NavigationEffect;
        expect(effect.type, NavigationType.go);
        expect(effect.node, same(startDestination));

        // Il ViewModel è nato nella zona fake: va chiuso qui dentro.
        vm.close();
        async.flushMicrotasks();
      });
    });
  }
}

void main() => SplashViewModelTest().run();

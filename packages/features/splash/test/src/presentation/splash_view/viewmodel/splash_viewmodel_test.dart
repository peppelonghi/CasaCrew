import 'package:flutter/widgets.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_splash/casacrew_splash.dart';
import 'package:casacrew_splash/src/presentation/splash_view/viewmodel/splash_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockSplashCoordinator extends Mock implements SplashCoordinator {}

class MockSessionRepository extends Mock implements SessionRepository {}

class SplashViewModelTest extends ViewModelTest<SplashViewModel> {
  late MockSplashCoordinator coordinator;
  late MockConnectivityService connectivity;
  late MockSessionRepository sessionRepository;

  final signinDestination = GraphNode(
    path: '/signin',
    builder: (_, _) => const SizedBox.shrink(),
  );
  final homeDestination = GraphNode(
    path: '/home',
    builder: (_, _) => const SizedBox.shrink(),
  );

  @override
  void setUpEach() {
    coordinator = MockSplashCoordinator();
    connectivity = MockConnectivityService();
    sessionRepository = MockSessionRepository();
    when(() => coordinator.getSignin()).thenReturn(signinDestination);
    when(() => coordinator.getHomeDestination()).thenReturn(homeDestination);
    when(() => sessionRepository.currentSession).thenReturn(null);
    when(
      () => sessionRepository.checkAccess(),
    ).thenAnswer((_) async => const Success(true));
    when(
      () => sessionRepository.signOut(),
    ).thenAnswer((_) async => const Success(null));
  }

  @override
  SplashViewModel createViewModel() => SplashViewModel(
    coordinator: coordinator,
    connectivityService: connectivity,
    sessionRepository: sessionRepository,
  );

  @override
  void tests() {
    test('SplashStarted senza sessione porta a signin', () {
      // Il ritardo di avvio è simulato: fakeAsync fa scorrere il tempo.
      fakeAsync((async) {
        final effects = <UiEffect>[];
        vm.uiEvents.listen(effects.add);

        async.elapse(const Duration(seconds: 2));

        final effect = effects.single as NavigationEffect;
        expect(effect.type, NavigationType.go);
        expect(effect.node, same(signinDestination));

        // Il ViewModel è nato nella zona fake: va chiuso qui dentro.
        vm.close();
        async.flushMicrotasks();
      });
    });

    test('SplashStarted con sessione attiva porta a home', () {
      when(() => sessionRepository.currentSession).thenReturn(
        const UserSession(
          userId: 'u1',
          email: 'mario@esempio.it',
          provider: AuthProviderType.emailPassword,
        ),
      );

      fakeAsync((async) {
        final effects = <UiEffect>[];
        vm.uiEvents.listen(effects.add);

        async.elapse(const Duration(seconds: 2));

        final effect = effects.single as NavigationEffect;
        expect(effect.type, NavigationType.go);
        expect(effect.node, same(homeDestination));

        vm.close();
        async.flushMicrotasks();
      });
    });

    test('SplashStarted con sessione ma senza invito fa signOut e porta a signin', () {
      when(() => sessionRepository.currentSession).thenReturn(
        const UserSession(
          userId: 'u1',
          email: 'mario@esempio.it',
          provider: AuthProviderType.emailPassword,
        ),
      );
      when(
        () => sessionRepository.checkAccess(),
      ).thenAnswer((_) async => const Success(false));

      fakeAsync((async) {
        final effects = <UiEffect>[];
        vm.uiEvents.listen(effects.add);

        async.elapse(const Duration(seconds: 2));

        final effect = effects.single as NavigationEffect;
        expect(effect.type, NavigationType.go);
        expect(effect.node, same(signinDestination));
        verify(() => sessionRepository.signOut()).called(1);

        vm.close();
        async.flushMicrotasks();
      });
    });
  }
}

void main() => SplashViewModelTest().run();

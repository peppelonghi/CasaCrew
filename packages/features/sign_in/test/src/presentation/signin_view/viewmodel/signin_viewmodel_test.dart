import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_signin/casacrew_signin.dart';
import 'package:casacrew_signin/src/presentation/signin_view/event/signin_event.dart';
import 'package:casacrew_signin/src/presentation/signin_view/viewmodel/signin_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:flutter/widgets.dart';

class MockSessionRepository extends Mock implements SessionRepository {}

class MockAuthStrategyFactory extends Mock implements AuthStrategyFactory {}

class MockSigninCoordinator extends Mock implements SigninCoordinator {}

class FakeAuthStrategy extends Fake implements AuthStrategy {}

class SigninViewModelTest extends ViewModelTest<SigninViewModel> {
  late MockConnectivityService connectivity;
  late MockSessionRepository sessionRepository;
  late MockSigninCoordinator coordinator;
  late MockAuthStrategyFactory strategyFactory;
  late FakeAuthStrategy fakeStrategy;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    sessionRepository = MockSessionRepository();
    coordinator = MockSigninCoordinator();
    strategyFactory = MockAuthStrategyFactory();
    fakeStrategy = FakeAuthStrategy();

    registerFallbackValue(fakeStrategy);

    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => coordinator.getHomeDestination()).thenReturn(
      GraphNode(path: '/home', builder: (_, _) => const SizedBox.shrink()),
    );
    when(
      () => strategyFactory.emailPassword(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenReturn(fakeStrategy);
    when(
      () => strategyFactory.google(
        idToken: any(named: 'idToken'),
        accessToken: any(named: 'accessToken'),
      ),
    ).thenReturn(fakeStrategy);
    when(() => sessionRepository.signIn(any())).thenAnswer(
      (_) async => const Success(
        UserSession(
          userId: 'u1',
          email: 'mario@esempio.it',
          provider: AuthProviderType.emailPassword,
        ),
      ),
    );
    when(
      () => sessionRepository.resetPassword(any()),
    ).thenAnswer((_) async => const Success(null));
  }

  @override
  SigninViewModel createViewModel() => SigninViewModel(
    connectivity,
    sessionRepository,
    coordinator,
    strategyFactory,
  );

  @override
  void tests() {
    test('InitSignin lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });

    test('SigninEmailChanged e SigninPasswordChanged aggiornano lo stato', () async {
      await pump();

      vm.dispatch(const SigninEmailChanged('mario@esempio.it'));
      vm.dispatch(const SigninPasswordChanged('segreta123'));
      await pump();

      expect(vm.state.data?.email, 'mario@esempio.it');
      expect(vm.state.data?.password, 'segreta123');
    });

    test('SigninSubmitted con dati non validi non chiama il repository', () async {
      await pump();

      vm.dispatch(const SigninSubmitted());
      await pump();

      expect(vm.state.data?.showValidationErrors, isTrue);
      verifyNever(() => sessionRepository.signIn(any()));
    });

    test('SigninSubmitted con dati validi usa emailPassword strategy', () async {
      await pump();

      vm.dispatch(const SigninEmailChanged('mario@esempio.it'));
      vm.dispatch(const SigninPasswordChanged('segreta123'));
      vm.dispatch(const SigninSubmitted());
      await pump();

      verify(
        () => strategyFactory.emailPassword(
          email: 'mario@esempio.it',
          password: 'segreta123',
        ),
      ).called(1);
      verify(() => sessionRepository.signIn(fakeStrategy)).called(1);
    });

    test('SigninWithGoogleRequested usa google strategy', () async {
      await pump();

      vm.dispatch(const SigninWithGoogleRequested(idToken: 'tok'));
      await pump();

      verify(
        () => strategyFactory.google(idToken: 'tok', accessToken: null),
      ).called(1);
      verify(() => sessionRepository.signIn(fakeStrategy)).called(1);
    });

    test('ForgotPasswordRequested con email valida invia resetPassword', () async {
      await pump();

      vm.dispatch(const SigninEmailChanged('mario@esempio.it'));
      vm.dispatch(const ForgotPasswordRequested());
      await pump();

      verify(() => sessionRepository.resetPassword('mario@esempio.it')).called(1);
    });

    test('GoToSignUp emette navigazione verso signUpNode', () async {
      await pump();

      final events = <UiEvent>[];
      final sub = vm.uiEvents.listen(events.add);

      vm.dispatch(const GoToSignUp());
      await pump();

      expect(events.whereType<NavigationEffect>(), hasLength(1));
      await sub.cancel();
    });
  }
}

void main() => SigninViewModelTest().run();

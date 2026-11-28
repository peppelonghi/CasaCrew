import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_signin/casacrew_signin.dart';
import 'package:casacrew_signin/src/presentation/sign_up/event/sign_up_event.dart';
import 'package:casacrew_signin/src/presentation/sign_up/viewmodel/sign_up_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:flutter/widgets.dart';

class MockSessionRepository extends Mock implements SessionRepository {}

class MockSigninCoordinator extends Mock implements SigninCoordinator {}

class SignUpViewModelTest extends ViewModelTest<SignUpViewModel> {
  late MockConnectivityService connectivity;
  late MockSessionRepository sessionRepository;
  late MockSigninCoordinator coordinator;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    sessionRepository = MockSessionRepository();
    coordinator = MockSigninCoordinator();

    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => coordinator.getHomeDestination()).thenReturn(
      GraphNode(path: '/home', builder: (_, _) => const SizedBox.shrink()),
    );
    when(
      () => sessionRepository.signUp(
        email: any(named: 'email'),
        password: any(named: 'password'),
        fullName: any(named: 'fullName'),
      ),
    ).thenAnswer(
      (_) async => const Success(
        UserSession(
          userId: 'u1',
          email: 'mario@esempio.it',
          fullName: 'Mario Rossi',
          provider: AuthProviderType.emailPassword,
        ),
      ),
    );
  }

  @override
  SignUpViewModel createViewModel() =>
      SignUpViewModel(connectivity, sessionRepository, coordinator);

  @override
  void tests() {
    test('InitSignUp lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });

    test('intent di modifica aggiornano i campi nello stato', () async {
      await pump();

      vm.dispatch(const SignUpFullNameChanged('Mario Rossi'));
      vm.dispatch(const SignUpEmailChanged('mario@esempio.it'));
      vm.dispatch(const SignUpPasswordChanged('Password123'));
      vm.dispatch(const SignUpConfirmPasswordChanged('Password123'));
      vm.dispatch(const SignUpConsentChanged(true));
      await pump();

      expect(vm.state.data?.fullName, 'Mario Rossi');
      expect(vm.state.data?.email, 'mario@esempio.it');
      expect(vm.state.data?.password, 'Password123');
      expect(vm.state.data?.confirmPassword, 'Password123');
      expect(vm.state.data?.consentAccepted, isTrue);
    });

    test('SignUpSubmitted con dati non validi non chiama il repository', () async {
      await pump();

      vm.dispatch(const SignUpSubmitted());
      await pump();

      expect(vm.state.data?.showValidationErrors, isTrue);
      verifyNever(
        () => sessionRepository.signUp(
          email: any(named: 'email'),
          password: any(named: 'password'),
          fullName: any(named: 'fullName'),
        ),
      );
    });

    test('SignUpSubmitted con dati validi chiama sessionRepository.signUp', () async {
      await pump();

      vm.dispatch(const SignUpFullNameChanged('Mario Rossi'));
      vm.dispatch(const SignUpEmailChanged('mario@esempio.it'));
      vm.dispatch(const SignUpPasswordChanged('Password123'));
      vm.dispatch(const SignUpConfirmPasswordChanged('Password123'));
      vm.dispatch(const SignUpConsentChanged(true));
      vm.dispatch(const SignUpSubmitted());
      await pump();

      verify(
        () => sessionRepository.signUp(
          email: 'mario@esempio.it',
          password: 'Password123',
          fullName: 'Mario Rossi',
        ),
      ).called(1);
    });

    test('GoToSignIn emette navigazione verso signinNode', () async {
      await pump();

      final events = <UiEvent>[];
      final sub = vm.uiEvents.listen(events.add);

      vm.dispatch(const GoToSignIn());
      await pump();

      expect(events.whereType<NavigationEffect>(), hasLength(1));
      await sub.cancel();
    });
  }
}

void main() => SignUpViewModelTest().run();

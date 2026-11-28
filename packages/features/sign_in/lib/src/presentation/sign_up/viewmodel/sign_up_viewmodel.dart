import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_signin/casacrew_signin.dart';
import '../event/sign_up_event.dart';
import '../uimodel/sign_up_state.dart';

class SignUpViewModel
    extends BaseViewModel<UiState<SignUpData>, SignUpIntent> {
  final SessionRepository _sessionRepository;
  final SigninCoordinator _coordinator;

  SignUpViewModel(
    ConnectivityService connectivityService,
    this._sessionRepository,
    this._coordinator,
  ) : super(
        const UiState<SignUpData>(
          isLoading: false,
          data: SignUpData(),
        ),
        connectivityService,
      ) {
    dispatch(const InitSignUp());
  }

  @override
  void registerIntents() {
    onIntent<InitSignUp>(_onInit);
    onIntent<SignUpFullNameChanged>(_onFullNameChanged);
    onIntent<SignUpEmailChanged>(_onEmailChanged);
    onIntent<SignUpPasswordChanged>(_onPasswordChanged);
    onIntent<SignUpConfirmPasswordChanged>(_onConfirmPasswordChanged);
    onIntent<SignUpConsentChanged>(_onConsentChanged);
    onIntent<SignUpSubmitted>(_onSubmitted);
    onIntent<GoToSignIn>(_onGoToSignIn);
  }

  Future<void> _onInit(
    InitSignUp event,
    Emitter<UiState<SignUpData>> emit,
  ) async {
    // Form starts with empty fields.
  }

  Future<void> _onFullNameChanged(
    SignUpFullNameChanged event,
    Emitter<UiState<SignUpData>> emit,
  ) async {
    final current = state.data ?? const SignUpData();
    emit(state.copyWith(data: current.copyWith(fullName: event.fullName)));
  }

  Future<void> _onEmailChanged(
    SignUpEmailChanged event,
    Emitter<UiState<SignUpData>> emit,
  ) async {
    final current = state.data ?? const SignUpData();
    emit(state.copyWith(data: current.copyWith(email: event.email)));
  }

  Future<void> _onPasswordChanged(
    SignUpPasswordChanged event,
    Emitter<UiState<SignUpData>> emit,
  ) async {
    final current = state.data ?? const SignUpData();
    emit(state.copyWith(data: current.copyWith(password: event.password)));
  }

  Future<void> _onConfirmPasswordChanged(
    SignUpConfirmPasswordChanged event,
    Emitter<UiState<SignUpData>> emit,
  ) async {
    final current = state.data ?? const SignUpData();
    emit(
      state.copyWith(
        data: current.copyWith(confirmPassword: event.confirmPassword),
      ),
    );
  }

  Future<void> _onConsentChanged(
    SignUpConsentChanged event,
    Emitter<UiState<SignUpData>> emit,
  ) async {
    final current = state.data ?? const SignUpData();
    emit(
      state.copyWith(
        data: current.copyWith(consentAccepted: event.accepted),
      ),
    );
  }

  Future<void> _onSubmitted(
    SignUpSubmitted event,
    Emitter<UiState<SignUpData>> emit,
  ) async {
    final current = state.data ?? const SignUpData();
    if (!current.canSubmit) {
      logDiagnostic('SignUpSubmitted validation failed');
      emit(state.copyWith(data: current.copyWith(showValidationErrors: true)));
      return;
    }

    logDiagnostic('SignUpSubmitted starting signUp for ${current.email.trim()}');
    await networkAction(
      emit,
      action: () => _sessionRepository.signUp(
        email: current.email.trim(),
        password: current.password,
        fullName: current.fullName.trim(),
      ),
      onSuccess: (session) {
        logDiagnostic('SignUpSubmitted success: userId=${session.userId}');
        emitNavigation(
          NavigationEffect.go(_coordinator.getHomeDestination()),
        );
      },
      onFailure: (error) {
        logDiagnostic('SignUpSubmitted failure: ${error.message}');
        emitEvent(
          MessageEvent(
            ShowSnackBar(
              message: error is NoInvitation
                  ? ResourceTextUiModel<SigninLocalizations>(
                      (l10n) => l10n.signinNoInvitation,
                    )
                  : TextUiModel.fromValue(error.message),
              style: SnackBarStyle.error,
            ),
          ),
        );
      },
    );
  }

  Future<void> _onGoToSignIn(
    GoToSignIn event,
    Emitter<UiState<SignUpData>> emit,
  ) async {
    emitNavigation(NavigationEffect.go(SigninRoutingModule.signinNode));
  }
}

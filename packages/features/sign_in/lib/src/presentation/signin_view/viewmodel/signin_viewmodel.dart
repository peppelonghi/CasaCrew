import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_signin/casacrew_signin.dart';
import '../event/signin_event.dart';
import '../uimodel/signin_state.dart';

class SigninViewModel extends BaseViewModel<UiState<SigninData>, SigninIntent> {
  final SessionRepository _repository;
  final SigninCoordinator _coordinator;
  final AuthStrategyFactory _authStrategyFactory;

  SigninViewModel(
    ConnectivityService connectivityService,
    this._repository,
    this._coordinator,
    this._authStrategyFactory,
  ) : super(
        const UiState<SigninData>(isLoading: false, data: SigninData()),
        connectivityService,
      ) {
    dispatch(const InitSignin());
  }

  @override
  void registerIntents() {
    onIntent<InitSignin>(_onInit);
    onIntent<SigninEmailChanged>(_onEmailChanged);
    onIntent<SigninPasswordChanged>(_onPasswordChanged);
    onIntent<SigninSubmitted>(_onSubmitted);
    onIntent<SigninWithGoogleRequested>(_onGoogleSignIn);
    onIntent<ForgotPasswordRequested>(_onForgotPassword);
    onIntent<GoToSignUp>(_onGoToSignUp);
  }

  Future<void> _onInit(
    InitSignin event,
    Emitter<UiState<SigninData>> emit,
  ) async {
    // Form starts with empty fields.
  }

  Future<void> _onEmailChanged(
    SigninEmailChanged event,
    Emitter<UiState<SigninData>> emit,
  ) async {
    final current = state.data ?? const SigninData();
    emit(state.copyWith(data: current.copyWith(email: event.email)));
  }

  Future<void> _onPasswordChanged(
    SigninPasswordChanged event,
    Emitter<UiState<SigninData>> emit,
  ) async {
    final current = state.data ?? const SigninData();
    emit(state.copyWith(data: current.copyWith(password: event.password)));
  }

  Future<void> _onSubmitted(
    SigninSubmitted event,
    Emitter<UiState<SigninData>> emit,
  ) async {
    final current = state.data ?? const SigninData();
    if (!current.canSubmit) {
      logDiagnostic(
        'SigninSubmitted validation failed: '
        'emailValid=${current.isEmailValid}, passwordValid=${current.isPasswordValid}',
      );
      emit(state.copyWith(data: current.copyWith(showValidationErrors: true)));
      emitEvent(
        MessageEvent(
          ShowSnackBar(
            message: ResourceTextUiModel<SigninLocalizations>(
              (l10n) => !current.isEmailValid
                  ? l10n.signinInvalidEmail
                  : l10n.signinInvalidPassword,
            ),
            style: SnackBarStyle.error,
          ),
        ),
      );
      return;
    }

    logDiagnostic(
      'SigninSubmitted starting signIn for ${current.email.trim()}',
    );
    await networkAction(
      emit,
      action: () => _repository.signIn(
        _authStrategyFactory.emailPassword(
          email: current.email.trim(),
          password: current.password,
        ),
      ),
      onSuccess: (session) {
        logDiagnostic('SigninSubmitted success: userId=${session.userId}');
        emitNavigation(
          NavigationEffect.go(_coordinator.getHomeDestination()),
        );
      },
      onFailure: (error) => _handleAuthFailure('SigninSubmitted', error),
    );
  }

  Future<void> _onGoogleSignIn(
    SigninWithGoogleRequested event,
    Emitter<UiState<SigninData>> emit,
  ) async {
    logDiagnostic('SigninWithGoogleRequested starting signIn');
    await networkAction(
      emit,
      action: () => _repository.signIn(
        _authStrategyFactory.google(
          idToken: event.idToken,
          accessToken: event.accessToken,
        ),
      ),
      onSuccess: (session) {
        logDiagnostic('SigninWithGoogleRequested success: ${session.userId}');
        emitNavigation(
          NavigationEffect.go(_coordinator.getHomeDestination()),
        );
      },
      onFailure: (error) =>
          _handleAuthFailure('SigninWithGoogleRequested', error),
    );
  }

  void _handleAuthFailure(String source, CasacrewError error) {
    logDiagnostic('$source failure: ${error.message}');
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
  }

  Future<void> _onForgotPassword(
    ForgotPasswordRequested event,
    Emitter<UiState<SigninData>> emit,
  ) async {
    final current = state.data ?? const SigninData();
    if (!current.isEmailValid) {
      logDiagnostic('ForgotPasswordRequested invalid email');
      emit(state.copyWith(data: current.copyWith(showValidationErrors: true)));
      emitEvent(
        MessageEvent(
          ShowSnackBar(
            message: ResourceTextUiModel<SigninLocalizations>(
              (l10n) => l10n.signinInvalidEmail,
            ),
            style: SnackBarStyle.error,
          ),
        ),
      );
      return;
    }

    await networkAction(
      emit,
      action: () => _repository.resetPassword(current.email.trim()),
      onSuccess: (_) {
        logDiagnostic('ForgotPasswordRequested email sent');
        emitEvent(
          MessageEvent(
            ShowSnackBar(
              message: ResourceTextUiModel<SigninLocalizations>(
                (l10n) => l10n.signinResetPasswordSent,
              ),
              style: SnackBarStyle.success,
            ),
          ),
        );
      },
    );
  }

  Future<void> _onGoToSignUp(
    GoToSignUp event,
    Emitter<UiState<SigninData>> emit,
  ) async {
    emitNavigation(NavigationEffect.push(SigninRoutingModule.signUpNode));
  }
}

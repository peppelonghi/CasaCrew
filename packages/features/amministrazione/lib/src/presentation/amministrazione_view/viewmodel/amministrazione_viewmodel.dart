import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import '../../../../l10n/amministrazione_localizations.dart';
import '../event/amministrazione_event.dart';
import '../uimodel/amministrazione_state.dart';

class AmministrazioneViewModel
    extends BaseViewModel<UiState<AmministrazioneData>, AmministrazioneIntent> {
  AmministrazioneViewModel(
    this._organizationRepository,
    ConnectivityService connectivityService,
  ) : super(
        const UiState<AmministrazioneData>(
          isLoading: false,
          data: AmministrazioneData(),
        ),
        connectivityService,
      ) {
    dispatch(const InitAmministrazione());
  }

  final OrganizationRepository _organizationRepository;

  AmministrazioneData get _current => state.data ?? const AmministrazioneData();

  @override
  void registerIntents() {
    onIntent<InitAmministrazione>(_onInit);
    onIntent<AmministrazioneEmailChanged>(_onEmailChanged);
    onIntent<AmministrazioneOrganizationSelected>(_onOrganizationSelected);
    onIntent<AmministrazioneInviteSubmitted>(_onInviteSubmitted);
    onIntent<AmministrazioneBackRequested>(
      (_, _) async => emitEvent(NavigationEffect.pop()),
    );
  }

  Future<void> _onInit(
    InitAmministrazione event,
    Emitter<UiState<AmministrazioneData>> emit,
  ) async {
    emit(
      state.copyWith(
        data: _current.copyWith(
          isLoadingOrganizations: true,
          clearLoadError: true,
        ),
      ),
    );
    await networkAction<List<Organization>>(
      emit,
      showLoader: false,
      action: _organizationRepository.getOrganizations,
      onRetry: () => dispatchIfOpen(event),
      onRetryCancel: () {
        if (!emit.isDone) {
          emit(
            state.copyWith(
              data: _current.copyWith(isLoadingOrganizations: false),
            ),
          );
        }
      },
      onSuccess: (data) {
        emit(
          state.copyWith(
            data: _current.copyWith(
              organizations: data,
              selectedOrganizationId:
                  _current.selectedOrganizationId ?? data.firstOrNull?.id,
              isLoadingOrganizations: false,
            ),
          ),
        );
      },
      onFailure: (error) {
        emit(
          state.copyWith(
            data: _current.copyWith(
              isLoadingOrganizations: false,
              loadError: error.message,
            ),
          ),
        );
      },
    );
  }

  Future<void> _onEmailChanged(
    AmministrazioneEmailChanged event,
    Emitter<UiState<AmministrazioneData>> emit,
  ) async {
    emit(
      state.copyWith(
        data: _current.copyWith(email: event.email, isEmailInvalid: false),
      ),
    );
  }

  Future<void> _onOrganizationSelected(
    AmministrazioneOrganizationSelected event,
    Emitter<UiState<AmministrazioneData>> emit,
  ) async {
    emit(
      state.copyWith(
        data: _current.copyWith(selectedOrganizationId: event.organizationId),
      ),
    );
  }

  Future<void> _onInviteSubmitted(
    AmministrazioneInviteSubmitted event,
    Emitter<UiState<AmministrazioneData>> emit,
  ) async {
    final trimmedEmail = _current.email.trim();
    if (!isValidEmail(trimmedEmail)) {
      emit(state.copyWith(data: _current.copyWith(isEmailInvalid: true)));
      return;
    }
    final organizationId = _current.selectedOrganizationId;
    if (organizationId == null || organizationId.isEmpty) {
      return;
    }

    emit(state.copyWith(data: _current.copyWith(isSubmitting: true)));
    await networkAction<void>(
      emit,
      showLoader: false,
      action: () => _organizationRepository.inviteUser(
        organizationId: organizationId,
        email: trimmedEmail,
      ),
      onRetry: () => dispatchIfOpen(event),
      onRetryCancel: () {
        if (!emit.isDone) {
          emit(state.copyWith(data: _current.copyWith(isSubmitting: false)));
        }
      },
      onSuccess: (_) {
        emit(
          state.copyWith(
            data: _current.copyWith(
              email: '',
              isSubmitting: false,
              isEmailInvalid: false,
            ),
          ),
        );
        emitEvent(
          MessageEvent(
            ShowSnackBar(
              message: ResourceTextUiModel<AmministrazioneLocalizations>(
                (l) => l.amministrazioneInviteSuccess,
              ),
              style: SnackBarStyle.success,
            ),
          ),
        );
      },
      onFailure: (error) {
        emit(state.copyWith(data: _current.copyWith(isSubmitting: false)));
        emitEvent(
          MessageEvent(
            ShowSnackBar(
              message: TextUiModel.fromValue(error.message),
              style: SnackBarStyle.error,
            ),
          ),
        );
      },
    );
  }
}

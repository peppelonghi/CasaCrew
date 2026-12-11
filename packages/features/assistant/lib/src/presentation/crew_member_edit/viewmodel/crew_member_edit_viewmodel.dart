import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import '../../../routing/crew_args.dart';
import '../event/crew_member_edit_event.dart';
import '../uimodel/crew_member_edit_state.dart';

/// ViewModel di Modifica membro.
///
/// Riceve [CrewMemberArgs], carica il membro da [CrewRepository], tiene nome
/// e carattere modificati e con "Salva" chiama [CrewRepository.save]. Se va
/// bene torna indietro: il tab Team si aggiorna da solo perché ascolta la
/// squadra.
class CrewMemberEditViewModel
    extends BaseViewModel<UiState<CrewMemberEditData>, CrewMemberEditIntent> {
  CrewMemberEditViewModel(this._crewRepository, ConnectivityService connectivityService)
    : super(
        const UiState<CrewMemberEditData>(data: CrewMemberEditData()),
        connectivityService,
      );

  final CrewRepository _crewRepository;

  CrewMemberEditData get _data => state.data ?? const CrewMemberEditData();

  void _update(Emitter<UiState<CrewMemberEditData>> emit, CrewMemberEditData data) {
    if (!emit.isDone) emit(state.copyWith(data: data));
  }

  @override
  void onArguments(Object arguments) {
    if (arguments is CrewMemberArgs) dispatch(InitCrewMemberEdit(arguments.role));
  }

  @override
  void registerIntents() {
    onIntent<InitCrewMemberEdit>(_onInit);
    onIntent<CrewMemberNameChanged>(
      (e, emit) => _update(emit, _data.copyWith(name: e.value, nameError: false)),
    );
    onIntent<CrewMemberCharacterChanged>(
      (e, emit) => _update(emit, _data.copyWith(character: e.character)),
    );
    onIntent<CrewMemberSaveRequested>(_onSave);
    onIntent<CrewMemberBackRequested>((_, _) => emitNavigation(NavigationEffect.pop()));
  }

  Future<void> _onInit(
    InitCrewMemberEdit e,
    Emitter<UiState<CrewMemberEditData>> emit,
  ) async {
    final crew = await _crewRepository.watchAll().first;
    final member = crew.dataOrNull?.where((m) => m.role == e.role).firstOrNull;
    if (member == null) {
      _snackBar((l10n) => l10n.crewLoadError, SnackBarStyle.error);
      emitNavigation(NavigationEffect.pop());
      return;
    }
    _update(
      emit,
      CrewMemberEditData(member: member, name: member.name, character: member.character),
    );
  }

  /// Nome vuoto: errore sul campo, nessun salvataggio. Salvataggio riuscito:
  /// messaggio e ritorno. Fallito: messaggio e resta aperta.
  Future<void> _onSave(
    CrewMemberSaveRequested e,
    Emitter<UiState<CrewMemberEditData>> emit,
  ) async {
    final data = _data;
    final member = data.member;
    if (member == null || data.isSaving) return;
    if (data.name.trim().isEmpty) {
      _update(emit, data.copyWith(nameError: true));
      return;
    }
    _update(emit, data.copyWith(isSaving: true));
    final result = await _crewRepository.save(
      member.copyWith(name: data.name.trim(), character: data.character),
    );
    _update(emit, _data.copyWith(isSaving: false));
    result.fold(
      (_) {
        _snackBar((l10n) => l10n.crewMemberSaved, SnackBarStyle.success);
        emitNavigation(NavigationEffect.pop());
      },
      (_) => _snackBar((l10n) => l10n.crewMemberSaveError, SnackBarStyle.error),
    );
  }

  void _snackBar(
    String Function(AssistantLocalizations l10n) resolver,
    SnackBarStyle style,
  ) => emitEvent(
    MessageEvent(
      ShowSnackBar(
        message: ResourceTextUiModel<AssistantLocalizations>(resolver),
        style: style,
      ),
    ),
  );
}

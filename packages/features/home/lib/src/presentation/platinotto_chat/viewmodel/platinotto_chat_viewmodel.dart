import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

import '../event/platinotto_chat_event.dart';
import '../uimodel/platinotto_chat_state.dart';

/// ViewModel della chat: osserva la conversazione del [PlatinottoManager] e
/// gli passa le azioni dell'utente. Non interpreta frasi e non tiene una
/// seconda copia della conversazione.
class PlatinottoChatViewModel
    extends BaseViewModel<UiState<PlatinottoChatData>, PlatinottoChatIntent> {
  PlatinottoChatViewModel(this._manager)
    : super(
        UiState<PlatinottoChatData>(
          data: PlatinottoChatData(conversation: _manager.current),
        ),
      ) {
    dispatch(const InitPlatinottoChat());
  }

  final PlatinottoManager _manager;

  PlatinottoChatData get _data => state.data ?? const PlatinottoChatData();

  @override
  void registerIntents() {
    onIntent<InitPlatinottoChat>(_onInit);
    onIntent<PlatinottoSendRequested>((e, _) => _manager.send(e.text));
    onIntent<PlatinottoTaskSelected>((e, _) => _manager.selectTask(e.kind));
    onIntent<PlatinottoPropertySelected>(
      (e, _) => _manager.selectProperty(e.property),
    );
    onIntent<PlatinottoToneChanged>((e, _) => _manager.setTone(e.tone));
    onIntent<PlatinottoSourceChanged>((e, _) => _manager.setSource(e.source));
    onIntent<PlatinottoGenerateRequested>((_, _) => _manager.generate());
    onIntent<PlatinottoRegenerateRequested>((_, _) => _manager.regenerate());
    onIntent<PlatinottoCopyRequested>((_, _) => _onCopy());
    onIntent<PlatinottoRestartRequested>((_, _) => _manager.restart());
    onIntent<PlatinottoOpenGraphicRequested>(
      (_, _) => _open(_manager.graphicDraft()),
    );
    onIntent<PlatinottoOpenTopicPostRequested>(
      (_, _) => _open(_manager.topicPostDraft()),
    );
    onIntent<PlatinottoUseAsCaptionRequested>((_, _) => _onUseAsCaption());
    onIntent<PlatinottoUseAsCaptionConfirmed>(
      (_, _) => _manager.useAsCaption(),
    );
  }

  Future<void> _onInit(
    InitPlatinottoChat e,
    Emitter<UiState<PlatinottoChatData>> emit,
  ) async {
    await _manager.load();
    if (emit.isDone) return;
    await emit.onEach<PlatinottoState>(
      _manager.state,
      onData: (conversation) => emit(
        state.copyWith(data: _data.copyWith(conversation: conversation)),
      ),
    );
  }

  void _open(Draft? draft) {
    if (draft != null) emitEvent(PlatinottoOpenDraftEffect(draft));
  }

  /// Con una didascalia già presente nella bozza si chiede conferma.
  Future<void> _onUseAsCaption() async {
    final caption =
        _data.conversation.request.property?.draft.caption.trim() ?? '';
    if (caption.isNotEmpty) {
      emitEvent(const PlatinottoConfirmReplaceCaptionEffect());
      return;
    }
    await _manager.useAsCaption();
  }

  /// Copia l'ultimo testo: quello del Team o la didascalia del post.
  void _onCopy() {
    final text = switch (_data.conversation.messages.reversed
        .whereType<PlatinottoMessage>()
        .map((m) => m.step)
        .where((s) => s is Generated || s is TopicPostReady)
        .firstOrNull) {
      Generated(:final text) => text.text.trim(),
      TopicPostReady(:final post) => post.caption.trim(),
      _ => '',
    };
    if (text.isNotEmpty) emitEvent(PlatinottoCopyEffect(text));
  }
}

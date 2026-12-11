import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:uuid/uuid.dart';
import '../../domain/domain.dart';

/// Testo scritto dall'AI per un [CrewTask] di tipo [T]. Pattern **Strategy**
/// (stesso contratto dei generator da modello) con un **Decorator** di
/// ripiego.
///
/// Uno solo per tutte le attività: cosa cambia da un'attività all'altra è il
/// prompt, che sta sul server nella Edge Function `write-property-text`.
///
/// Il giro:
/// 1. controlla che la bozza [CrewTask.draftId] sia sul server; se è ancora
///    in coda prova a inviarla ([DraftRepository.refresh]);
/// 2. manda a `write-property-text` solo id della bozza, tipo, tono, cliente e
///    persona: i dati dell'immobile il server li legge dalla bozza;
/// 3. restituisce il testo con origine [TextOrigin.ai].
///
/// Se un passo fallisce (bozza non sincronizzata, niente rete, budget AI
/// finito, errore dell'AI) usa [fallback], il generator da modello della
/// stessa attività: il consulente ha sempre un testo, e l'etichetta "Da
/// modello" dice la verità.
class AiTaskGenerator<T extends CrewTask> implements TaskGenerator<T> {
  AiTaskGenerator(
    this._api,
    this._drafts, {
    required this.fallback,
    Uuid uuid = const Uuid(),
  }) : _uuid = uuid;

  final PropertyTextApiClient _api;
  final DraftRepository _drafts;
  final Uuid _uuid;

  /// Il generator da modello da usare quando l'AI non può rispondere.
  final TaskGenerator<T> fallback;

  @override
  Future<Result<GeneratedText>> generate(T task, CrewMember persona) async {
    try {
      if (!await _isOnServer(task.draftId)) {
        return await fallback.generate(task, persona);
      }
      final response = await _api.generate(
        PropertyTextRequestDto(
          requestId: _uuid.v4(),
          draftId: task.draftId,
          kind: task.kind.name,
          tone: task.tone.name,
          personaName: persona.name,
          personaCharacter: persona.character.name,
          clientName: task is ClientTask ? task.clientName : null,
        ),
      );
      final text = response.text.trim();
      if (text.isEmpty) return await fallback.generate(task, persona);
      return Result.success(GeneratedText(text: text, origin: TextOrigin.ai));
    } catch (e) {
      debugPrint(
        'Casacrew --> [AiTaskGenerator] ${task.kind.name}: $e, uso il modello',
      );
      return fallback.generate(task, persona);
    }
  }

  /// `true` se la bozza è sincronizzata, anche dopo averla inviata adesso.
  Future<bool> _isOnServer(String draftId) async {
    if (await _syncState(draftId) == DraftSyncState.synced) return true;
    await _drafts.refresh();
    return await _syncState(draftId) == DraftSyncState.synced;
  }

  Future<DraftSyncState?> _syncState(String draftId) async {
    final drafts = (await _drafts.watchAll().first).dataOrNull ?? const [];
    return drafts.where((d) => d.id == draftId).firstOrNull?.syncState;
  }
}

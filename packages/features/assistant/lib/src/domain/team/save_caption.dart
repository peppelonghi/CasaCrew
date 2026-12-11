import 'package:casacrew_core/casacrew_core.dart' show casacrewPrint;
import 'package:casacrew_domain/casacrew_domain.dart';

/// Salva una didascalia (es. la «Didascalia del post» del Team) nella bozza
/// del suo immobile. Un solo punto per Platinotto e per la schermata Attività.
///
/// La conferma la chiede chi mostra il pulsante: [needsConfirmation] dice se
/// la bozza ha già una didascalia diversa che verrebbe sostituita.
class SaveCaption {
  SaveCaption(this._drafts);

  final DraftRepository _drafts;

  /// Limite della didascalia (Instagram/Facebook).
  static const int maxLength = 2200;

  /// [text] pulito e tagliato a [maxLength].
  static String fit(String text) {
    final t = text.trim();
    return t.length <= maxLength ? t : t.substring(0, maxLength).trimRight();
  }

  /// La bozza ha già una didascalia, diversa da [text]: chiedere conferma.
  static bool needsConfirmation(Draft draft, String text) {
    final current = draft.caption.trim();
    return current.isNotEmpty && current != fit(text);
  }

  /// Salva [text] come didascalia di [draft]. Restituisce la bozza aggiornata.
  Future<Result<Draft>> call(Draft draft, String text) async {
    final caption = fit(text);
    if (caption.isEmpty) {
      _log('ignorato: testo vuoto');
      return const Failure(GenericError());
    }
    final updated = draft.copyWith(caption: caption);
    _log('${draft.id} caratteri=${caption.length}');
    final result = await _drafts.update(updated);
    return switch (result) {
      Success() => Success(updated),
      Failure(:final error) => Failure(error),
    };
  }

  static void _log(String message) =>
      casacrewPrint('[SaveCaption] $message');
}

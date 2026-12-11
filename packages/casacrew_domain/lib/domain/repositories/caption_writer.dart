import 'package:casacrew_common/casacrew_common.dart';

import '../models/crew_member.dart';
import '../models/draft.dart';

/// Scrive con l'AI la didascalia del post di un immobile, dai dati della sua
/// bozza. Lo usa il dettaglio bozza («Crea con l'AI»). Implementazione:
/// `CaptionWriterImpl` nel modulo assistant (stesso motore del Team,
/// `write-property-text`). Non salva: la didascalia la salva chi la chiede.
abstract interface class CaptionWriter {
  /// [draft] deve essere una bozza immobile già salvata (il server legge i
  /// dati da lì).
  Future<Result<String>> write(Draft draft, Character tone);
}

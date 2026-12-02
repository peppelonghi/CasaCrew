import 'dart:typed_data';

import 'package:casacrew_common/casacrew_common.dart';

import '../models/draft.dart';

/// Le firme dell'agente, una per sezione ([DraftKind.property] = Studio
/// Grafiche, [DraftKind.topic] = Contenuti social). Si compilano una volta e
/// si ritrovano a ogni nuova grafica o nuovo post e su ogni dispositivo.
///
/// Local-first come le bozze: si salvano sul dispositivo e partono verso il
/// server appena c'è rete. Ritratto e logo caricati dal dispositivo vanno
/// nello Storage: nella firma restituita sono riferimenti `media:` (vedi
/// [mediaImageRef]), validi su ogni dispositivo.
abstract class SignatureRepository {
  /// La firma salvata della sezione [kind]; `null` se non è mai stata
  /// salvata. Emette di nuovo quando cambia (anche da un altro dispositivo).
  Stream<Result<DraftSignature?>> watch(DraftKind kind);

  /// Salva [signature] come firma della sezione [kind].
  Future<Result<void>> save(DraftKind kind, DraftSignature signature);

  /// Invia le modifiche in attesa e scarica le firme dal server.
  Future<Result<void>> refresh();

  /// I byte di un'immagine `media:` (ritratto o logo), per disegnarla.
  Future<Result<Uint8List>> loadMedia(String ref);
}

/// Prefisso dei riferimenti alle immagini nello Storage dell'app.
const String mediaImagePrefix = 'media:';

/// Riferimento a un file nello Storage (`media:<percorso>`).
String mediaImageRef(String path) => '$mediaImagePrefix$path';

/// Il percorso nello Storage di un riferimento `media:`; null se non lo è.
String? mediaImagePath(String ref) => ref.startsWith(mediaImagePrefix)
    ? ref.substring(mediaImagePrefix.length)
    : null;

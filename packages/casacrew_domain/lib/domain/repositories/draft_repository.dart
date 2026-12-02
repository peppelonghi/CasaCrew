import 'dart:typed_data';

import '../models/draft.dart';
import '../models/social_publish_type.dart';
import 'package:casacrew_common/casacrew_common.dart';

/// Bozze social, local-first: si leggono e si scrivono sul dispositivo e
/// partono verso il server appena c'è rete.
///
/// Senza rete create, update e delete riescono lo stesso (la bozza resta
/// [DraftSyncState.pending]). Un `Failure` vuol dire che la bozza è salvata
/// sul dispositivo ma il server l'ha rifiutata o è cambiata altrove: il
/// messaggio dice cosa sistemare.
abstract class DraftRepository {
  /// Le bozze non cancellate, dalla più recente.
  Stream<Result<List<Draft>>> watchAll();

  /// Nuova bozza con la grafica [image] (PNG o JPG).
  Future<Result<Draft>> create({
    required Uint8List image,
    required String caption,
    required DraftFormat format,
    required DraftSubject subject,
    DraftLayout layout = const DraftLayout(),
    DraftSignature signature = const DraftSignature(),
    Set<DraftChannel> channels = const {},
    SocialPublishType? placement,
  });

  /// Salva didascalia, canali, formato, destinazione, soggetto, impaginazione
  /// e firma di [draft].
  Future<Result<void>> update(Draft draft);

  Future<Result<void>> delete(String id);

  /// Invia le modifiche in attesa e scarica quelle fatte altrove.
  Future<Result<void>> refresh();
}

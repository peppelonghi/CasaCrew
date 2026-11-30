import 'dart:typed_data';

import 'package:casacrew_common/casacrew_common.dart';

import '../models/draft.dart';
import '../models/social_publish_type.dart';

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

  /// Nuova bozza con la grafica [image] (PNG o JPG) e i componenti dello Studio.
  Future<Result<Draft>> create({
    required Uint8List image,
    required String caption,
    required DraftFormat format,
    Set<DraftChannel> channels = const {},
    SocialPublishType? placement,
    String? title,
    ListingContract? contract,
    String? city,
    String? area,
    String? sqm,
    String? rooms,
    String? baths,
    String? price,
    PricePeriod? pricePeriod,
    String? energyClass,
    String? referenceCode,
    String? coverImageUrl,
    String? importedSourceUrl,
    String? templateId,
    double? cropX,
    double? cropY,
    bool? showPrice,
    bool? showFacts,
    String? postKind,
    DateTime? openHouseDate,
    String? openHouseStart,
    String? openHouseEnd,
    String? soldInDays,
    String? brandName,
    String? brandRole,
    String? brandContact,
    String? portraitUrl,
    double? portraitScale,
    double? portraitX,
    double? portraitY,
    String? logoUrl,
    bool? logoOnDark,
  });

  /// Salva didascalia, canali, formato, destinazione e componenti di [draft].
  Future<Result<void>> update(Draft draft);

  Future<Result<void>> delete(String id);

  /// Invia le modifiche in attesa e scarica quelle fatte altrove.
  Future<Result<void>> refresh();
}

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../datasource/draft_dao.dart';
import '../datasource/profile_dao.dart';
import '../datasource/signature_dao.dart';
import '../entity/draft_entity.dart';
import '../entity/profile_entity.dart';
import '../entity/signature_entity.dart';

part 'app_database.g.dart';

/// Il database del dispositivo. Uno per utente: si apre da `UserDatabase`.
@DriftDatabase(
  tables: [DraftTable, SignatureTable, ProfileTable],
  daos: [DraftDao, SignatureDao, ProfileDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// Il file dell'utente [userId]: `casacrew_<userId>`.
  factory AppDatabase.forUser(String userId) => AppDatabase(
        driftDatabase(
          name: 'casacrew_${userId.replaceAll(RegExp('[^A-Za-z0-9]'), '')}',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ),
      );

  /// 3: colonne reali di Studio su DraftTable.
  /// 4: punto di partenza (kind, topic, body) su DraftTable.
  /// 5: firma dei post su un argomento (signature_text).
  /// 6: firme dell'agente (SignatureTable).
  /// 7: profilo utente e organizzazione di default (ProfileTable).
  /// 8: variante scura del logo agenzia (logoDarkRef) su SignatureTable.
  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, to) async {
          if (from < 2) await m.createTable(draftTable);
          if (from < 3) {
            for (final column in [
              draftTable.title,
              draftTable.contract,
              draftTable.city,
              draftTable.area,
              draftTable.sqm,
              draftTable.rooms,
              draftTable.baths,
              draftTable.price,
              draftTable.pricePeriod,
              draftTable.energyClass,
              draftTable.referenceCode,
              draftTable.coverImageUrl,
              draftTable.importedSourceUrl,
              draftTable.templateId,
              draftTable.cropX,
              draftTable.cropY,
              draftTable.showPrice,
              draftTable.showFacts,
              draftTable.postKind,
              draftTable.openHouseDate,
              draftTable.openHouseStart,
              draftTable.openHouseEnd,
              draftTable.soldInDays,
              draftTable.brandName,
              draftTable.brandRole,
              draftTable.brandContact,
              draftTable.portraitUrl,
              draftTable.portraitScale,
              draftTable.portraitX,
              draftTable.portraitY,
              draftTable.logoUrl,
              draftTable.logoOnDark,
            ]) {
              await m.addColumn(draftTable, column);
            }
          }
          if (from < 4) {
            for (final column in [draftTable.kind, draftTable.topic, draftTable.body]) {
              await m.addColumn(draftTable, column);
            }
          }
          if (from < 5) await m.addColumn(draftTable, draftTable.signatureText);
          if (from < 6) await m.createTable(signatureTable);
          if (from < 7) await m.createTable(profileTable);
          if (from < 8) await m.addColumn(signatureTable, signatureTable.logoDarkRef);
        },
      );
}

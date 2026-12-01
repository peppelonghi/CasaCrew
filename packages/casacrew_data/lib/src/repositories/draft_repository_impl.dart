import 'dart:async';
import 'dart:typed_data';

import 'package:casacrew_common/casacrew_common.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart' show DraftDto;
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../datasource/draft/draft_local_datasource.dart';
import '../datasource/draft/draft_remote_client.dart';
import '../mappers/draft_mapper.dart';
import '../sync/local_first_sync.dart';
import '../sync/sync_issues.dart';

/// Bozze social local-first: Drift prima, Supabase dietro (vedi
/// `docs/SYNC.md`).
///
/// La grafica si carica nello Storage (file col nome della bozza) prima di
/// inviare la riga; senza rete al prossimo [refresh] si carica prima la
/// grafica, poi la riga.
@LazySingleton(as: DraftRepository)
class DraftRepositoryImpl implements DraftRepository {
  DraftRepositoryImpl({
    required DraftLocalDataSource localDataSource,
    required DraftRemoteClient remoteClient,
  })  : _local = localDataSource,
        _remote = remoteClient,
        _sync = LocalFirstSync(localDataSource, remoteClient, const DraftSyncMapper());

  final DraftLocalDataSource _local;
  final DraftRemoteClient _remote;
  final LocalFirstSync<DraftEntity, DraftDto> _sync;
  final _uuid = const Uuid();

  @override
  Stream<Result<List<Draft>>> watchAll() => _sync.watchAll().transform(
        StreamTransformer<List<DraftEntity>, Result<List<Draft>>>.fromHandlers(
          handleData: (rows, sink) => sink.add(Result.success(rows.map((e) => e.toDomain()).toList())),
          handleError: (error, _, sink) => sink.add(Result.failure(_error(error))),
        ),
      );

  @override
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
  }) async {
    final id = _uuid.v4();
    final draft = DraftEntity(
      id: id,
      caption: caption,
      format: draftFormatCode(format),
      channels: [for (final c in channels) c.name],
      placement: placement?.name,
      image: image,
      title: title,
      contract: contract?.name,
      city: city,
      area: area,
      sqm: sqm,
      rooms: rooms,
      baths: baths,
      price: price,
      pricePeriod: pricePeriod?.name,
      energyClass: energyClass,
      referenceCode: referenceCode,
      coverImageUrl: coverImageUrl,
      importedSourceUrl: importedSourceUrl,
      templateId: templateId,
      cropX: cropX,
      cropY: cropY,
      showPrice: showPrice,
      showFacts: showFacts,
      postKind: postKind,
      openHouseDate: openHouseDate?.toIso8601String(),
      openHouseStart: openHouseStart,
      openHouseEnd: openHouseEnd,
      soldInDays: soldInDays,
      brandName: brandName,
      brandRole: brandRole,
      brandContact: brandContact,
      portraitUrl: portraitUrl,
      portraitScale: portraitScale,
      portraitX: portraitX,
      portraitY: portraitY,
      logoUrl: logoUrl,
      logoOnDark: logoOnDark,
      editedAt: _now(),
      imagePath: await _tryUpload(id, image),
    );
    final saved = await _run(() => _sync.save(draft));
    final row = await _sync.find(draft.id);
    return saved.flatMap((_) => Result.success((row ?? draft).toDomain()));
  }

  @override
  Future<Result<void>> update(Draft draft) async {
    if (await _sync.find(draft.id) == null) return Result.failure(const NotFoundError('Bozza non trovata.'));
    final imagePath = draft.image == null ? null : await _tryUpload(draft.id, draft.image!);
    return _run(() => _sync.update(
          draft.id,
          (known) => known!.copyWith(
            caption: draft.caption,
            format: draftFormatCode(draft.format),
            channels: [for (final c in draft.channels) c.name],
            placement: draft.placement?.name,
            image: draft.image,
            imagePath: imagePath ?? known.imagePath,
            title: draft.title,
            contract: draft.contract?.name,
            city: draft.city,
            area: draft.area,
            sqm: draft.sqm,
            rooms: draft.rooms,
            baths: draft.baths,
            price: draft.price,
            pricePeriod: draft.pricePeriod?.name,
            energyClass: draft.energyClass,
            referenceCode: draft.referenceCode,
            coverImageUrl: draft.coverImageUrl,
            importedSourceUrl: draft.importedSourceUrl,
            templateId: draft.templateId,
            cropX: draft.cropX,
            cropY: draft.cropY,
            showPrice: draft.showPrice,
            showFacts: draft.showFacts,
            postKind: draft.postKind,
            openHouseDate: draft.openHouseDate?.toIso8601String(),
            openHouseStart: draft.openHouseStart,
            openHouseEnd: draft.openHouseEnd,
            soldInDays: draft.soldInDays,
            brandName: draft.brandName,
            brandRole: draft.brandRole,
            brandContact: draft.brandContact,
            portraitUrl: draft.portraitUrl,
            portraitScale: draft.portraitScale,
            portraitX: draft.portraitX,
            portraitY: draft.portraitY,
            logoUrl: draft.logoUrl,
            logoOnDark: draft.logoOnDark,
            editedAt: _now(),
          ),
        ));
  }

  @override
  Future<Result<void>> delete(String id) async {
    final existing = await _sync.find(id);
    if (existing == null) return Result.success(null);
    if (existing.imagePath != null) {
      await _tryDeleteImage(existing.imagePath!);
    }
    final now = _now();
    return _run(() => _sync.update(id, (known) => known!.copyWith(deletedAt: now, editedAt: now)));
  }

  @override
  Future<Result<void>> refresh() => _run(() async {
        await _uploadPendingImages();
        final before = {
          for (final d in await _local.watchAll().first)
            d.id: (updatedAt: d.sync.updatedAt, pending: d.sync.pending),
        };
        await _sync.refresh();
        await _downloadMissingImages(before);
      });

  /// Grafiche di bozze in attesa non ancora caricate: si caricano prima
  /// dell'invio. Se il caricamento non riesce la bozza parte senza grafica e
  /// la grafica si riprova al prossimo giro.
  Future<void> _uploadPendingImages() async {
    for (final draft in await _local.pending()) {
      final image = draft.image;
      if (image == null || draft.imagePath != null || draft.deletedAt != null) continue;
      final path = await _tryUpload(draft.id, image);
      if (path != null) await _local.save(draft.copyWith(imagePath: path));
    }
  }

  Future<String?> _tryUpload(String draftId, Uint8List image) async {
    try {
      return await _remote.uploadImage(draftId, image);
    } on Exception catch (e) {
      debugPrint('DraftRepository._tryUpload($draftId) error: $e');
      return null; // senza rete: ci riprova refresh()
    }
  }

  /// Bozze arrivate o aggiornate da un altro dispositivo: scarica la grafica dallo Storage.
  Future<void> _downloadMissingImages(
    Map<String, ({String? updatedAt, bool pending})> before,
  ) async {
    for (final draft in await _local.watchAll().first) {
      if (draft.imagePath == null || draft.deletedAt != null) continue;
      final prev = before[draft.id];
      final updatedRemotely =
          prev != null && !prev.pending && prev.updatedAt != draft.sync.updatedAt;
      if (draft.image != null && !updatedRemotely) continue;
      debugPrint(
        'DraftRepository._downloadMissingImages id=${draft.id} '
        'hasImage=${draft.image != null} prevUpdated=${prev?.updatedAt} '
        'newUpdated=${draft.sync.updatedAt} path=${draft.imagePath}',
      );
      final bytes = await _tryDownload(draft.imagePath!);
      if (bytes != null) await _local.save(draft.copyWith(image: bytes));
    }
  }

  Future<Uint8List?> _tryDownload(String path) async {
    try {
      return await _remote.downloadImage(path);
    } on Exception catch (e) {
      debugPrint('DraftRepository._tryDownload($path) error: $e');
      return null;
    }
  }

  Future<void> _tryDeleteImage(String path) async {
    try {
      await _remote.deleteImage(path);
    } on Exception catch (e) {
      debugPrint('DraftRepository._tryDeleteImage($path) error: $e');
    }
  }

  Future<Result<void>> _run(Future<void> Function() action) async {
    try {
      await action();
      return Result.success(null);
    } catch (e) {
      return Result.failure(_error(e));
    }
  }

  CasacrewError<dynamic> _error(Object error) => syncError(error, reasonText: _reasonText);

  static String? _reasonText(String reason) => switch (reason) {
        'write_not_allowed' => 'serve un abbonamento attivo',
        'social_drafts_caption_check' => 'la didascalia deve avere da 1 a 2.200 caratteri',
        'social_drafts_channels_check' => 'canali non validi',
        _ => null,
      };

  static String _now() => DateTime.now().toUtc().toIso8601String();
}

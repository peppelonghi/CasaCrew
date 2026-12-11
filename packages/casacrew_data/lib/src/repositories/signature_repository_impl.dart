import 'dart:typed_data';

import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:synchronized/synchronized.dart';
import 'package:uuid/uuid.dart';

import '../datasource/signature/signature_local_datasource.dart';
import '../datasource/signature/signature_remote_client.dart';
import '../mappers/draft_mapper.dart';
import '../mappers/signature_mapper.dart';
import '../sync/local_first_sync.dart';
import '../sync/sync_issues.dart';
import 'signature_media_cache_stub.dart'
    if (dart.library.io) 'signature_media_cache_io.dart';

/// Implementazione local-first di [SignatureRepository] sopra Drift + Supabase.
@LazySingleton(as: SignatureRepository)
class SignatureRepositoryImpl implements SignatureRepository {
  SignatureRepositoryImpl({
    required SignatureLocalDataSource localDataSource,
    required SignatureRemoteClient remoteClient,
  }) : this.forTest(
          localDataSource: localDataSource,
          remoteClient: remoteClient,
        );

  SignatureRepositoryImpl.forTest({
    required SyncLocalDataSource<SignatureEntity> localDataSource,
    required SignatureRemoteClient remoteClient,
    Future<Uint8List> Function(String path)? readLocalFile,
    String? mediaCacheDirPath,
  })  : _localDataSource = localDataSource,
        _remoteClient = remoteClient,
        _mediaStore = SignatureMediaCache(cacheDirPath: mediaCacheDirPath),
        _readLocalFileOverride = readLocalFile,
        _sync = LocalFirstSync<SignatureEntity, SignatureDto>(
          localDataSource,
          remoteClient,
          const SignatureSyncMapper(),
        );

  static const _uuid = Uuid();

  final SyncLocalDataSource<SignatureEntity> _localDataSource;
  final SignatureRemoteClient _remoteClient;
  final SignatureMediaCache _mediaStore;
  final Future<Uint8List> Function(String path)? _readLocalFileOverride;
  final LocalFirstSync<SignatureEntity, SignatureDto> _sync;

  final Lock _refreshLock = Lock();
  final Map<String, String> _uploadedMediaCache = {};
  final Map<String, String> _resolvedRefToMediaRef = {};
  final Map<String, String> _mediaRefToResolvedRef = {};
  final Map<String, Uint8List> _mediaCache = {};

  Future<Uint8List> _readBytes(String ref) =>
      _readLocalFileOverride?.call(ref) ?? _mediaStore.readLocalFile(ref);

  @override
  Stream<Result<DraftSignature?>> watch(DraftKind kind) {
    final kindCode = draftKindCode(kind);
    return _sync
        .watchAll()
        .asyncMap<Result<DraftSignature?>>((entities) async {
          final entity = entities.where((e) => e.kind == kindCode).firstOrNull;
          if (entity == null) return const Success(null);
          final domain = entity.toDomain();
          final portraitUrl = await _resolveMediaRefToDisplayRef(domain.portraitUrl);
          final logoUrl = await _resolveMediaRefToDisplayRef(domain.logoUrl);
          final logoDarkUrl =
              await _resolveMediaRefToDisplayRef(domain.logoDarkUrl);
          return Success(
            DraftSignature(
              name: domain.name,
              role: domain.role,
              contact: domain.contact,
              text: domain.text,
              portraitUrl: portraitUrl,
              portraitScale: domain.portraitScale,
              portraitX: domain.portraitX,
              portraitY: domain.portraitY,
              logoUrl: logoUrl,
              logoDarkUrl: logoDarkUrl,
              logoOnDark: domain.logoOnDark,
            ),
          );
        })
        .onErrorReturnWith((error, _) => Failure(GenericError(error.toString())));
  }

  @override
  Future<Result<void>> save(DraftKind kind, DraftSignature signature) async {
    try {
      final kindCode = draftKindCode(kind);
      final entities = await _sync.watchAll().first;
      final existing = entities.where((e) => e.kind == kindCode).firstOrNull;
      final id = existing?.id ?? _deterministicId(kindCode);

      String? portraitRef = signature.portraitUrl;
      String? logoRef = signature.logoUrl;
      String? logoDarkRef = signature.logoDarkUrl;
      try {
        portraitRef = await _ensureUploaded(
          section: kindCode,
          slot: 'portrait',
          ref: signature.portraitUrl,
        );
        logoRef = await _ensureUploaded(
          section: kindCode,
          slot: 'logo',
          ref: signature.logoUrl,
        );
        logoDarkRef = await _ensureUploaded(
          section: kindCode,
          slot: 'logo_dark',
          ref: signature.logoDarkUrl,
        );
      } catch (_) {
        // Offline o errore temporaneo: salva il riferimento locale e marca pending;
        // _uploadPendingMedia() ci riproverà al prossimo refresh().
      }

      await _sync.save(
        signature.toEntity(
          id: id,
          kind: kind,
          portraitRef: portraitRef,
          logoRef: logoRef,
          logoDarkRef: logoDarkRef,
        ),
      );
      return const Success(null);
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  @override
  Future<Result<void>> refresh() => _refreshLock.synchronized(() async {
        try {
          await _uploadPendingMedia();
          await _sync.refresh();
          return const Success(null);
        } on SyncIssuesException catch (e) {
          return Failure(GenericError(syncIssuesMessage(e)));
        } catch (e) {
          return Failure(GenericError(e.toString()));
        }
      });

  @override
  Future<Result<Uint8List>> loadMedia(String ref) async {
    try {
      final cached = _mediaCache[ref];
      if (cached != null) return Success(cached);

      final path = mediaImagePath(ref);
      if (path == null) {
        final bytes = await _readBytes(ref);
        _mediaCache[ref] = bytes;
        return Success(bytes);
      }

      final diskCached = await _mediaStore.readCached(path);
      if (diskCached != null) {
        final (resolvedRef, bytes) = diskCached;
        _mediaCache[ref] = bytes;
        _mediaRefToResolvedRef[ref] = resolvedRef;
        _resolvedRefToMediaRef[resolvedRef] = ref;
        return Success(bytes);
      }

      final bytes = await _remoteClient.downloadMedia(path);
      final resolvedRef = await _mediaStore.writeCache(path, bytes);
      _mediaCache[ref] = bytes;
      _mediaRefToResolvedRef[ref] = resolvedRef;
      _resolvedRefToMediaRef[resolvedRef] = ref;
      return Success(bytes);
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  String _deterministicId(String kindCode) {
    final userId = _remoteClient.currentUserId ?? 'local';
    return _uuid.v5(Namespace.url.value, '$userId:$kindCode');
  }

  Future<String?> _resolveMediaRefToDisplayRef(String? ref) async {
    if (ref == null) return null;
    final path = mediaImagePath(ref);
    if (path == null) return ref;

    final inMem = _mediaRefToResolvedRef[ref];
    if (inMem != null) return inMem;

    final diskCached = await _mediaStore.readCached(path);
    if (diskCached != null) {
      final (resolvedRef, bytes) = diskCached;
      _mediaCache[ref] = bytes;
      _mediaRefToResolvedRef[ref] = resolvedRef;
      _resolvedRefToMediaRef[resolvedRef] = ref;
      return resolvedRef;
    }

    try {
      final bytes = await _remoteClient.downloadMedia(path);
      final resolvedRef = await _mediaStore.writeCache(path, bytes);
      _mediaCache[ref] = bytes;
      _mediaRefToResolvedRef[ref] = resolvedRef;
      _resolvedRefToMediaRef[resolvedRef] = ref;
      return resolvedRef;
    } catch (_) {
      return ref;
    }
  }

  Future<void> _uploadPendingMedia() async {
    final all = await _sync.watchAll().first;
    for (final entity in all) {
      if (!entity.pending) continue;
      final newPortraitRef = await _ensureUploaded(
        section: entity.kind,
        slot: 'portrait',
        ref: entity.portraitRef,
      );
      final newLogoRef = await _ensureUploaded(
        section: entity.kind,
        slot: 'logo',
        ref: entity.logoRef,
      );
      final newLogoDarkRef = await _ensureUploaded(
        section: entity.kind,
        slot: 'logo_dark',
        ref: entity.logoDarkRef,
      );
      if (newPortraitRef != entity.portraitRef ||
          newLogoRef != entity.logoRef ||
          newLogoDarkRef != entity.logoDarkRef) {
        await _localDataSource.save(
          entity.copyWith(
            portraitRef: newPortraitRef,
            logoRef: newLogoRef,
            logoDarkRef: newLogoDarkRef,
          ),
        );
      }
    }
  }

  Future<String?> _ensureUploaded({
    required String section,
    required String slot,
    required String? ref,
  }) async {
    if (ref == null || ref.isEmpty || !_isUploadableRef(ref)) {
      return ref;
    }
    final knownMediaRef = _resolvedRefToMediaRef[ref];
    if (knownMediaRef != null) {
      return knownMediaRef;
    }
    final bytes = await _readBytes(ref);
    final cacheKey = '$section/$slot:${_bytesFingerprint(bytes)}';
    final cached = _uploadedMediaCache[cacheKey];
    if (cached != null) {
      return cached;
    }
    final path = await _remoteClient.uploadMedia(
      section: section,
      slot: slot,
      extension: _fileExtension(ref),
      bytes: bytes,
    );
    // Il file su Storage ha un percorso fisso per sezione e slot (upsert):
    // la copia su disco di quel percorso va riscritta, altrimenti al
    // prossimo avvio si rileggerebbe il ritratto o il logo precedente.
    try {
      await _mediaStore.writeCache(path, bytes);
    } catch (_) {
      // Solo cache: al limite il file si riscarica.
    }
    final mediaRef = mediaImageRef(path);
    _uploadedMediaCache[cacheKey] = mediaRef;
    _mediaCache[mediaRef] = bytes;
    _mediaRefToResolvedRef[mediaRef] = ref;
    _resolvedRefToMediaRef[ref] = mediaRef;
    return mediaRef;
  }

  static bool _isUploadableRef(String ref) =>
      !ref.startsWith(mediaImagePrefix) &&
      !ref.startsWith('demo:') &&
      !ref.startsWith('http://') &&
      !ref.startsWith('https://');

  static String _fileExtension(String ref) {
    if (ref.startsWith('data:')) {
      final mime = UriData.parse(ref).mimeType.toLowerCase();
      if (mime.contains('png')) return 'png';
      if (mime.contains('webp')) return 'webp';
      return 'jpg';
    }
    final dot = ref.lastIndexOf('.');
    if (dot == -1 || dot == ref.length - 1) return 'jpg';
    final ext = ref.substring(dot + 1).toLowerCase();
    return ext.contains('/') || ext.contains(r'\') ? 'jpg' : ext;
  }

  static String _bytesFingerprint(Uint8List bytes) {
    var hash = 0x811c9dc5;
    for (final b in bytes) {
      hash ^= b;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return '${bytes.length}:$hash';
  }
}

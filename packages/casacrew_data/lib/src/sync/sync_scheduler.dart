import 'dart:async';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';

/// Fa partire il sync da solo e tiene aperto il database dell'utente giusto.
///
/// | Quando | Cosa fa |
/// | --- | --- |
/// | Accesso verificato (login, o controllo dell'invito all'avvio) | apre il database di quell'utente e sincronizza |
/// | Logout | chiude il database |
/// | L'app torna in primo piano | sincronizza |
/// | Torna la rete | sincronizza |
///
/// Un sync alla volta: se ne arriva un altro mentre uno è in corso, si
/// aggancia a quello.
@LazySingleton(as: SyncRepository)
class SyncScheduler implements SyncRepository {
  SyncScheduler(
    this._session,
    this._database,
    this._connectivity,
    this._drafts,
    this._signatures,
    this._profiles,
  );

  final SessionRepository _session;
  final UserDatabase _database;
  final ConnectivityService _connectivity;
  final DraftRepository _drafts;
  final SignatureRepository _signatures;
  final ProfileRepository _profiles;

  static const _autoSyncCooldown = Duration(seconds: 30);

  final _subscriptions = <StreamSubscription<Object?>>[];
  AppLifecycleListener? _lifecycle;
  Future<Result<void>>? _running;
  Future<void> _sessionChange = Future.value();
  DateTime? _lastAutoSyncAt;

  @override
  Future<void> start() async {
    if (_lifecycle != null) return;
    _lifecycle = AppLifecycleListener(onResume: () => unawaited(_autoSync()));
    await _onSession(_session.verifiedSession);
    _subscriptions
      ..add(_session.watchVerifiedSession().listen((session) {
        // In fila: un cambio di utente alla volta; un errore non deve rompere la coda.
        _sessionChange = _sessionChange
            .then((_) => _onSession(session))
            .catchError((Object e, StackTrace st) {
              debugPrint('[SyncScheduler] _onSession error: $e\n$st');
            });
      }))
      ..add(
        _connectivity
            .watchConnection()
            .distinct()
            .where((online) => online)
            .listen((_) => unawaited(_autoSync())),
      );
  }

  Future<Result<void>> _autoSync() {
    final now = DateTime.now();
    final last = _lastAutoSyncAt;
    if (last != null && now.difference(last) < _autoSyncCooldown) {
      return Future.value(const Success(null));
    }
    _lastAutoSyncAt = now;
    return syncNow();
  }

  Future<void> _onSession(UserSession? session) async {
    if (session == null) return _database.close();
    if (_database.userId == session.userId) return;
    await _database.open(session.userId);
    _lastAutoSyncAt = DateTime.now();
    unawaited(syncNow());
  }

  @override
  Future<Result<void>> syncNow() {
    if (_database.userId == null) return Future.value(const Success(null));
    return _running ??= _syncAll().whenComplete(() => _running = null);
  }

  /// Tutte le tabelle sincronizzate. Una nuova tabella si aggiunge qui.
  Future<Result<void>> _syncAll() async {
    final results = [
      await _drafts.refresh(),
      await _signatures.refresh(),
      await _profiles.refresh(),
    ];
    return results.firstWhere((r) => r.isFailure, orElse: () => const Success(null));
  }

  @override
  Future<int> pendingCount() async {
    final database = _database.currentOrNull;
    if (database == null) return 0;
    final drafts = await database.draftDao.pending();
    final signatures = await database.signatureDao.pending();
    final profiles = await database.profileDao.pending();
    return drafts.length + signatures.length + profiles.length;
  }

  @override
  @disposeMethod
  Future<void> dispose() async {
    _lifecycle?.dispose();
    _lifecycle = null;
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
    _subscriptions.clear();
  }
}

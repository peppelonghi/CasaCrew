import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:synchronized/synchronized.dart';

import '../datasource/profile/profile_local_datasource.dart';
import '../datasource/profile/profile_remote_client.dart';
import '../mappers/profile_mapper.dart';
import '../sync/local_first_sync.dart';
import '../sync/sync_issues.dart';

/// Implementazione local-first di [ProfileRepository] sopra Drift + Supabase.
@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl({
    required ProfileLocalDataSource localDataSource,
    required ProfileRemoteClient remoteClient,
  }) : this.forTest(
         localDataSource: localDataSource,
         remoteClient: remoteClient,
       );

  ProfileRepositoryImpl.forTest({
    required SyncLocalDataSource<ProfileEntity> localDataSource,
    required ProfileRemoteClient remoteClient,
  }) : _sync = LocalFirstSync<ProfileEntity, ProfileDto>(
         localDataSource,
         remoteClient,
         const ProfileSyncMapper(),
       );

  final LocalFirstSync<ProfileEntity, ProfileDto> _sync;
  final Lock _refreshLock = Lock();

  @override
  Stream<Result<Profile?>> watch() => _sync
      .watchAll()
      .map<Result<Profile?>>(
        (entities) => Success(entities.firstOrNull?.toDomain()),
      )
      .onErrorReturnWith((error, _) => Failure(GenericError(error.toString())));

  @override
  Future<Result<void>> save(Profile profile) async {
    try {
      await _sync.save(profile.toEntity());
      return const Success(null);
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  @override
  Future<Result<void>> refresh() => _refreshLock.synchronized(() async {
    try {
      await _sync.refresh();
      return const Success(null);
    } on SyncIssuesException catch (e) {
      return Failure(GenericError(syncIssuesMessage(e)));
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  });
}

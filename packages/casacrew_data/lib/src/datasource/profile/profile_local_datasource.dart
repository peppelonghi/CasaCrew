import 'package:casacrew_local/casacrew_local.dart';
import 'package:injectable/injectable.dart';

/// Sorgente locale del profilo utente (Drift `ProfileDao`).
abstract class ProfileLocalDataSource
    implements SyncLocalDataSource<ProfileEntity> {}

@LazySingleton(as: ProfileLocalDataSource)
class ProfileLocalDataSourceImpl extends UserScopedLocalDataSource<ProfileEntity>
    implements ProfileLocalDataSource {
  ProfileLocalDataSourceImpl(UserDatabase database)
      : super(database, (db) => db.profileDao);
}

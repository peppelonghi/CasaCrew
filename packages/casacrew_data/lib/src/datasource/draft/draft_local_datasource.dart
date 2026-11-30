import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';

/// Le bozze social sul dispositivo (Drift), viste dal sync.
abstract class DraftLocalDataSource implements SyncLocalDataSource<DraftEntity> {}

/// Le bozze nel database dell'utente collegato, firmate con la sua email.
@LazySingleton(as: DraftLocalDataSource)
class DraftLocalDataSourceImpl extends AuthoredLocalDataSource<DraftEntity> implements DraftLocalDataSource {
  DraftLocalDataSourceImpl(UserDatabase database, SupabaseClient client)
      : super(
          UserScopedLocalDataSource(database, (db) => db.draftDao),
          author: () async => client.auth.currentUser?.email,
        );
}

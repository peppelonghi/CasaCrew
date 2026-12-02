import 'package:casacrew_local/casacrew_local.dart';
import 'package:injectable/injectable.dart';

/// Sorgente locale delle firme dell'agente.
abstract class SignatureLocalDataSource implements AuthoredLocalDataSource<SignatureEntity> {}

@LazySingleton(as: SignatureLocalDataSource)
class SignatureLocalDataSourceImpl extends UserScopedLocalDataSource<SignatureEntity>
    implements SignatureLocalDataSource {
  SignatureLocalDataSourceImpl(UserDatabase database)
      : super(database, (db) => db.signatureDao);
}

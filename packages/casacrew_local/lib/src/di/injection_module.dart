import 'package:injectable/injectable.dart';

import '../database/user_database.dart';

@module
abstract class LocalInjectionModule {
  /// Il database del dispositivo dell'utente collegato. I DAO si prendono da
  /// qui (`userDatabase.current.draftDao`), non dalla DI: cambiano con
  /// l'utente.
  @singleton
  UserDatabase get userDatabase => UserDatabase();
}

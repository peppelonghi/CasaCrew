import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../database/user_database.dart';

@module
abstract class LocalInjectionModule {
  /// Il database del dispositivo dell'utente collegato. I DAO si prendono da
  /// qui (`userDatabase.current.draftDao`), non dalla DI: cambiano con
  /// l'utente.
  @singleton
  UserDatabase get userDatabase => UserDatabase();

  @lazySingleton
  SharedPreferencesAsync get sharedPreferences => SharedPreferencesAsync();
}

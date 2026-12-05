//@GeneratedMicroModule;CasacrewLocalPackageModule;package:casacrew_local/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_local/src/database/user_database.dart' as _i179;
import 'package:casacrew_local/src/datasource/calendar_local_data_source.dart'
    as _i1044;
import 'package:casacrew_local/src/di/injection_module.dart' as _i384;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

class CasacrewLocalPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final localInjectionModule = _$LocalInjectionModule();
    gh.singleton<_i179.UserDatabase>(() => localInjectionModule.userDatabase);
    gh.lazySingleton<_i460.SharedPreferencesAsync>(
        () => localInjectionModule.sharedPreferences);
    gh.lazySingleton<_i1044.CalendarLocalDataSource>(() =>
        _i1044.CalendarLocalDataSourceImpl(gh<_i460.SharedPreferencesAsync>()));
  }
}

class _$LocalInjectionModule extends _i384.LocalInjectionModule {}

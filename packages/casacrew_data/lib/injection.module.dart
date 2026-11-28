//@GeneratedMicroModule;CasacrewDataPackageModule;package:casacrew_data/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_data/src/auth/auth_strategy_factory_impl.dart'
    as _i199;
import 'package:casacrew_data/src/datasource/graphic_template/graphic_template_remote_client.dart'
    as _i316;
import 'package:casacrew_data/src/repositories/graphic_template_repository_impl.dart'
    as _i839;
import 'package:casacrew_data/src/repositories/listing_import_repository_impl.dart'
    as _i193;
import 'package:casacrew_data/src/repositories/repo_example_impl.dart'
    as _i1039;
import 'package:casacrew_data/src/repositories/session_repository_impl.dart'
    as _i197;
import 'package:casacrew_domain/casacrew_domain.dart' as _i139;
import 'package:casacrew_network/casacrew_network.dart' as _i145;
import 'package:injectable/injectable.dart' as _i526;

class CasacrewDataPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.lazySingleton<_i316.GraphicTemplateRemoteClient>(
        () => _i316.GraphicTemplateRemoteClientImpl());
    gh.lazySingleton<_i139.ListingImportRepository>(() =>
        _i193.ListingImportRepositoryImpl(
            gh<_i145.ListingScrapingApiClient>()));
    gh.lazySingleton<_i139.AuthStrategyFactory>(
        () => _i199.AuthStrategyFactoryImpl(gh<_i145.AuthRemoteDataSource>()));
    gh.lazySingleton<_i139.RepoExample>(
        () => _i1039.RepoExampleImpl(gh<_i145.ExampleApiClient>()));
    gh.lazySingleton<_i139.GraphicTemplateRepository>(() =>
        _i839.GraphicTemplateRepositoryImpl(
            remoteClient: gh<_i316.GraphicTemplateRemoteClient>()));
    gh.lazySingleton<_i139.SessionRepository>(
        () => _i197.SessionRepositoryImpl(gh<_i145.AuthRemoteDataSource>()));
  }
}

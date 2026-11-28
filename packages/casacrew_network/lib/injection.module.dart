//@GeneratedMicroModule;CasacrewNetworkPackageModule;package:casacrew_network/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_network/injection.dart' as _i630;
import 'package:casacrew_network/src/auth/auth_remote_data_source.dart'
    as _i452;
import 'package:casacrew_network/src/auth/supabase_auth_remote_data_source.dart'
    as _i669;
import 'package:casacrew_network/src/example/api/example_api_client.dart'
    as _i812;
import 'package:casacrew_network/src/scraping/api/listing_scraping_api_client.dart'
    as _i256;
import 'package:dio/dio.dart' as _i361;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

class CasacrewNetworkPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final networkInjectionModule = _$NetworkInjectionModule();
    gh.lazySingleton<_i361.Dio>(() => networkInjectionModule.dio);
    await gh.lazySingletonAsync<_i454.SupabaseClient>(
      () => networkInjectionModule.supabaseClient,
      preResolve: true,
    );
    gh.lazySingleton<_i452.AuthRemoteDataSource>(
        () => _i669.SupabaseAuthRemoteDataSource(gh<_i454.SupabaseClient>()));
    gh.lazySingleton<_i812.ExampleApiClient>(
        () => networkInjectionModule.exampleApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i256.ListingScrapingApiClient>(
        () => networkInjectionModule.listingScrapingApiClient(
              gh<_i361.Dio>(),
              gh<_i454.SupabaseClient>(),
            ));
  }
}

class _$NetworkInjectionModule extends _i630.NetworkInjectionModule {}

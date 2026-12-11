//@GeneratedMicroModule;CasacrewNetworkPackageModule;package:casacrew_network/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_network/injection.dart' as _i630;
import 'package:casacrew_network/src/auth/auth_remote_data_source.dart'
    as _i452;
import 'package:casacrew_network/src/auth/google_calendar_auth_client.dart'
    as _i294;
import 'package:casacrew_network/src/auth/google_native_login_client.dart'
    as _i282;
import 'package:casacrew_network/src/auth/google_sign_in_initializer.dart'
    as _i674;
import 'package:casacrew_network/src/auth/supabase_auth_remote_data_source.dart'
    as _i669;
import 'package:casacrew_network/src/calendar/api/google_calendar_api_client.dart'
    as _i290;
import 'package:casacrew_network/src/property_text/api/property_text_api_client.dart'
    as _i342;
import 'package:casacrew_network/src/scraping/api/listing_scraping_api_client.dart'
    as _i256;
import 'package:casacrew_network/src/topic_post/api/topic_post_api_client.dart'
    as _i816;
import 'package:dio/dio.dart' as _i361;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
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
    gh.lazySingleton<_i116.GoogleSignIn>(
        () => networkInjectionModule.googleSignIn);
    gh.lazySingleton<_i674.GoogleSignInInitializer>(
        () => _i674.GoogleSignInInitializer(gh<_i116.GoogleSignIn>()));
    gh.lazySingleton<_i452.AuthRemoteDataSource>(
        () => _i669.SupabaseAuthRemoteDataSource(gh<_i454.SupabaseClient>()));
    gh.lazySingleton<_i290.GoogleCalendarApiClient>(
        () => networkInjectionModule.googleCalendarApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i256.ListingScrapingApiClient>(() =>
        networkInjectionModule
            .listingScrapingApiClient(gh<_i454.SupabaseClient>()));
    gh.lazySingleton<_i342.PropertyTextApiClient>(() => networkInjectionModule
        .propertyTextApiClient(gh<_i454.SupabaseClient>()));
    gh.lazySingleton<_i816.TopicPostApiClient>(() =>
        networkInjectionModule.topicPostApiClient(gh<_i454.SupabaseClient>()));
    gh.lazySingleton<_i282.GoogleNativeLoginClient>(() =>
        _i282.GoogleNativeLoginClientImpl(gh<_i674.GoogleSignInInitializer>()));
    gh.lazySingleton<_i294.GoogleCalendarAuthClient>(() =>
        _i294.GoogleCalendarAuthClientImpl.create(
            gh<_i674.GoogleSignInInitializer>()));
  }
}

class _$NetworkInjectionModule extends _i630.NetworkInjectionModule {}

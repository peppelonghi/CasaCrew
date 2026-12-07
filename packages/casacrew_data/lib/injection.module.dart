//@GeneratedMicroModule;CasacrewDataPackageModule;package:casacrew_data/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_core/casacrew_core.dart' as _i668;
import 'package:casacrew_data/src/auth/auth_strategy_factory_impl.dart'
    as _i199;
import 'package:casacrew_data/src/crew/crew_data_module.dart' as _i490;
import 'package:casacrew_data/src/datasource/calendar/calendar_remote_client.dart'
    as _i383;
import 'package:casacrew_data/src/datasource/crew/crew_local_datasource.dart'
    as _i400;
import 'package:casacrew_data/src/datasource/draft/draft_local_datasource.dart'
    as _i446;
import 'package:casacrew_data/src/datasource/draft/draft_remote_client.dart'
    as _i825;
import 'package:casacrew_data/src/datasource/graphic_template/graphic_template_remote_client.dart'
    as _i316;
import 'package:casacrew_data/src/datasource/invitation/invitation_remote_client.dart'
    as _i793;
import 'package:casacrew_data/src/datasource/organization/organization_remote_client.dart'
    as _i419;
import 'package:casacrew_data/src/datasource/profile/profile_local_datasource.dart'
    as _i590;
import 'package:casacrew_data/src/datasource/profile/profile_remote_client.dart'
    as _i743;
import 'package:casacrew_data/src/datasource/signature/signature_local_datasource.dart'
    as _i189;
import 'package:casacrew_data/src/datasource/signature/signature_remote_client.dart'
    as _i195;
import 'package:casacrew_data/src/repositories/calendar_repository_impl.dart'
    as _i1014;
import 'package:casacrew_data/src/repositories/crew_repository_impl.dart'
    as _i254;
import 'package:casacrew_data/src/repositories/draft_repository_impl.dart'
    as _i863;
import 'package:casacrew_data/src/repositories/graphic_template_repository_impl.dart'
    as _i839;
import 'package:casacrew_data/src/repositories/invitation_repository_impl.dart'
    as _i564;
import 'package:casacrew_data/src/repositories/listing_import_repository_impl.dart'
    as _i193;
import 'package:casacrew_data/src/repositories/mock_platinotto_repository.dart'
    as _i639;
import 'package:casacrew_data/src/repositories/organization_repository_impl.dart'
    as _i520;
import 'package:casacrew_data/src/repositories/profile_repository_impl.dart'
    as _i34;
import 'package:casacrew_data/src/repositories/session_repository_impl.dart'
    as _i197;
import 'package:casacrew_data/src/repositories/signature_repository_impl.dart'
    as _i318;
import 'package:casacrew_data/src/sync/sync_scheduler.dart' as _i36;
import 'package:casacrew_domain/casacrew_domain.dart' as _i139;
import 'package:casacrew_local/casacrew_local.dart' as _i80;
import 'package:casacrew_network/casacrew_network.dart' as _i145;
import 'package:injectable/injectable.dart' as _i526;

class CasacrewDataPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final crewDataModule = _$CrewDataModule();
    gh.lazySingleton<_i316.GraphicTemplateRemoteClient>(
        () => _i316.GraphicTemplateRemoteClientImpl());
    gh.lazySingleton<_i400.CrewLocalDataSource>(
        () => _i400.CrewLocalDataSourceImpl());
    gh.lazySingleton<_i139.PlatinottoRepository>(
        () => _i639.MockPlatinottoRepository());
    gh.lazySingleton<_i139.ListingImportRepository>(() =>
        _i193.ListingImportRepositoryImpl(
            gh<_i145.ListingScrapingApiClient>()));
    gh.lazySingleton<_i446.DraftLocalDataSource>(
        () => _i446.DraftLocalDataSourceImpl(
              gh<_i80.UserDatabase>(),
              gh<_i145.SupabaseClient>(),
            ));
    gh.lazySingleton<_i139.CrewRepository>(() => _i254.CrewRepositoryImpl(
        localDataSource: gh<_i400.CrewLocalDataSource>()));
    gh.lazySingleton<_i189.SignatureLocalDataSource>(
        () => _i189.SignatureLocalDataSourceImpl(gh<_i80.UserDatabase>()));
    gh.lazySingleton<_i139.GraphicTemplateRepository>(() =>
        _i839.GraphicTemplateRepositoryImpl(
            remoteClient: gh<_i316.GraphicTemplateRemoteClient>()));
    gh.lazySingleton<_i743.ProfileRemoteClient>(
        () => _i743.ProfileRemoteClientImpl(gh<_i145.SupabaseClient>()));
    gh.lazySingleton<_i419.OrganizationRemoteClient>(
        () => _i419.OrganizationRemoteClientImpl(gh<_i145.SupabaseClient>()));
    gh.lazySingleton<_i590.ProfileLocalDataSource>(
        () => _i590.ProfileLocalDataSourceImpl(gh<_i80.UserDatabase>()));
    gh.lazySingleton<_i195.SignatureRemoteClient>(
        () => _i195.SignatureRemoteClientImpl(gh<_i145.SupabaseClient>()));
    gh.lazySingleton<_i139.AuthStrategyFactory>(
        () => _i199.AuthStrategyFactoryImpl(
              gh<_i145.AuthRemoteDataSource>(),
              gh<_i145.GoogleNativeLoginClient>(),
            ));
    gh.lazySingleton<_i793.InvitationRemoteClient>(
        () => _i793.InvitationRemoteClientImpl(gh<_i145.SupabaseClient>()));
    gh.lazySingleton<_i383.CalendarRemoteClient>(
        () => _i383.CalendarRemoteClientImpl(
              authClient: gh<_i145.GoogleCalendarAuthClient>(),
              apiClient: gh<_i145.GoogleCalendarApiClient>(),
            ));
    gh.lazySingleton<_i825.DraftRemoteClient>(() => _i825.DraftRemoteClientImpl(
          gh<_i145.SupabaseClient>(),
          gh<_i80.UserDatabase>(),
        ));
    gh.lazySingleton<_i139.ProfileRepository>(() => _i34.ProfileRepositoryImpl(
          localDataSource: gh<_i590.ProfileLocalDataSource>(),
          remoteClient: gh<_i743.ProfileRemoteClient>(),
        ));
    gh.lazySingleton<_i139.SignatureRepository>(
        () => _i318.SignatureRepositoryImpl(
              localDataSource: gh<_i189.SignatureLocalDataSource>(),
              remoteClient: gh<_i195.SignatureRemoteClient>(),
            ));
    gh.lazySingleton<_i139.OrganizationRepository>(() =>
        _i520.OrganizationRepositoryImpl(
            remoteClient: gh<_i419.OrganizationRemoteClient>()));
    gh.lazySingleton<_i139.DraftRepository>(() => _i863.DraftRepositoryImpl(
          localDataSource: gh<_i446.DraftLocalDataSource>(),
          remoteClient: gh<_i825.DraftRemoteClient>(),
        ));
    gh.lazySingleton<_i139.CrewTaskRunner>(() => crewDataModule.crewTaskRunner(
          gh<_i145.CrewGenerateApiClient>(),
          gh<_i139.DraftRepository>(),
        ));
    gh.lazySingleton<_i139.InvitationRepository>(() =>
        _i564.InvitationRepositoryImpl(
            remoteClient: gh<_i793.InvitationRemoteClient>()));
    gh.lazySingleton<_i139.CalendarRepository>(
        () => _i1014.CalendarRepositoryImpl(
              remoteClient: gh<_i383.CalendarRemoteClient>(),
              localDataSource: gh<_i80.CalendarLocalDataSource>(),
            ));
    gh.lazySingleton<_i139.SessionRepository>(() => _i197.SessionRepositoryImpl(
          gh<_i145.AuthRemoteDataSource>(),
          gh<_i139.CalendarRepository>(),
        ));
    gh.lazySingleton<_i139.SyncRepository>(
      () => _i36.SyncScheduler(
        gh<_i139.SessionRepository>(),
        gh<_i80.UserDatabase>(),
        gh<_i668.ConnectivityService>(),
        gh<_i139.DraftRepository>(),
        gh<_i139.SignatureRepository>(),
        gh<_i139.ProfileRepository>(),
      ),
      dispose: (i) => i.dispose(),
    );
  }
}

class _$CrewDataModule extends _i490.CrewDataModule {}

//@GeneratedMicroModule;CasacrewHomePackageModule;package:casacrew_home/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_core/casacrew_core.dart' as _i668;
import 'package:casacrew_domain/casacrew_domain.dart' as _i139;
import 'package:casacrew_home/src/di/injection.dart' as _i784;
import 'package:casacrew_home/src/presentation/draft_detail/viewmodel/draft_detail_viewmodel.dart'
    as _i356;
import 'package:casacrew_home/src/presentation/home_shell/viewmodel/home_shell_viewmodel.dart'
    as _i782;
import 'package:casacrew_home/src/presentation/platinotto_chat/viewmodel/platinotto_chat_viewmodel.dart'
    as _i299;
import 'package:casacrew_home/src/presentation/tab_agenda/viewmodel/agenda_viewmodel.dart'
    as _i797;
import 'package:casacrew_home/src/presentation/tab_draft/viewmodel/draft_viewmodel.dart'
    as _i465;
import 'package:casacrew_home/src/presentation/tab_post/viewmodel/post_viewmodel.dart'
    as _i222;
import 'package:casacrew_home/src/presentation/tab_recent/viewmodel/recent_viewmodel.dart'
    as _i222;
import 'package:casacrew_home/src/presentation/tab_studio/viewmodel/studio_viewmodel.dart'
    as _i957;
import 'package:casacrew_home/src/presentation/tab_team/viewmodel/team_viewmodel.dart'
    as _i971;
import 'package:casacrew_home/src/routing/home_coordinator.dart' as _i73;
import 'package:casacrew_home/src/routing/home_routing_module.dart' as _i466;
import 'package:casacrew_navigation/casacrew_navigation.dart' as _i119;
import 'package:injectable/injectable.dart' as _i526;

class CasacrewHomePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final homeInjectionModule = _$HomeInjectionModule();
    gh.lazySingleton<_i119.NavigationGraph>(
      () => _i466.HomeRoutingModule(),
      instanceName: 'home',
    );
    gh.factory<_i957.StudioViewModel>(() => homeInjectionModule.studioViewModel(
          gh<_i668.ConnectivityService>(),
          gh<_i139.ListingImportRepository>(),
          gh<_i139.GraphicTemplateRepository>(),
          gh<_i139.DraftRepository>(),
          gh<_i139.SignatureRepository>(),
          gh<_i73.HomeCoordinator>(),
        ));
    gh.factory<_i222.PostViewModel>(() => homeInjectionModule.postViewModel(
          gh<_i668.ConnectivityService>(),
          gh<_i139.GraphicTemplateRepository>(),
          gh<_i139.DraftRepository>(),
          gh<_i139.SignatureRepository>(),
          gh<_i73.HomeCoordinator>(),
        ));
    gh.factory<_i222.RecentViewModel>(() => homeInjectionModule.recentViewModel(
          gh<_i668.ConnectivityService>(),
          gh<_i139.DraftRepository>(),
          gh<_i139.CrewRepository>(),
          gh<_i139.CalendarRepository>(),
        ));
    gh.factory<_i971.TeamViewModel>(() => homeInjectionModule.teamViewModel(
          gh<_i139.CrewRepository>(),
          gh<_i73.HomeCoordinator>(),
          gh<_i668.ConnectivityService>(),
        ));
    gh.factory<_i797.AgendaViewModel>(() => _i797.AgendaViewModel(
          gh<_i139.CalendarRepository>(),
          gh<_i668.ConnectivityService>(),
        ));
    gh.lazySingleton<_i139.PlatinottoManager>(
        () => homeInjectionModule.platinottoManager(
              gh<_i139.PlatinottoRepository>(),
              gh<_i139.CrewTaskRunner>(),
              gh<_i139.CrewRepository>(),
              gh<_i139.DraftRepository>(),
            ));
    gh.factory<_i465.DraftViewModel>(() => homeInjectionModule.draftViewModel(
          gh<_i668.ConnectivityService>(),
          gh<_i139.DraftRepository>(),
        ));
    gh.factory<_i356.DraftDetailViewModel>(
        () => homeInjectionModule.draftDetailViewModel(
              gh<_i668.ConnectivityService>(),
              gh<_i139.DraftRepository>(),
            ));
    gh.factory<_i782.HomeShellViewModel>(
        () => homeInjectionModule.homeShellViewModel(
              gh<_i668.ConnectivityService>(),
              gh<_i139.SessionRepository>(),
              gh<_i139.ProfileRepository>(),
              gh<_i73.HomeCoordinator>(),
              gh<_i139.PlatinottoManager>(),
            ));
    gh.factory<_i299.PlatinottoChatViewModel>(() => homeInjectionModule
        .platinottoChatViewModel(gh<_i139.PlatinottoManager>()));
  }
}

class _$HomeInjectionModule extends _i784.HomeInjectionModule {}

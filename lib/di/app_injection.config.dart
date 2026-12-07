// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:casacrew_amministrazione/casacrew_amministrazione.dart'
    as _i235;
import 'package:casacrew_amministrazione/src/di/injection.module.dart' as _i313;
import 'package:casacrew_core/casacrew_core.dart' as _i668;
import 'package:casacrew_crew/casacrew_crew.dart' as _i378;
import 'package:casacrew_crew/src/di/injection.module.dart' as _i909;
import 'package:casacrew_data/casacrew_data.dart' as _i19;
import 'package:casacrew_debug/casacrew_debug.dart' as _i98;
import 'package:casacrew_debug/src/di/injection.module.dart' as _i974;
import 'package:casacrew_domain/casacrew_domain.dart' as _i139;
import 'package:casacrew_home/casacrew_home.dart' as _i203;
import 'package:casacrew_home/src/di/injection.module.dart' as _i847;
import 'package:casacrew_local/casacrew_local.dart' as _i80;
import 'package:casacrew_navigation/casacrew_navigation.dart' as _i119;
import 'package:casacrew_network/casacrew_network.dart' as _i145;
import 'package:casacrew_profile/casacrew_profile.dart' as _i153;
import 'package:casacrew_profile/src/di/injection.module.dart' as _i1053;
import 'package:casacrew_signin/casacrew_signin.dart' as _i671;
import 'package:casacrew_signin/src/di/injection.module.dart' as _i13;
import 'package:casacrew_splash/casacrew_splash.dart' as _i345;
import 'package:casacrew_splash/src/di/injection.module.dart' as _i997;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../app/share_link_service.dart' as _i742;
import '../routing/app_router.dart' as _i282;
import '../routing/coordinators/app_amministrazione_coordinator.dart' as _i78;
import '../routing/coordinators/app_crew_coordinator.dart' as _i676;
import '../routing/coordinators/app_debug_coordinator.dart' as _i1015;
import '../routing/coordinators/app_home_coordinator.dart' as _i618;
import '../routing/coordinators/app_profile_coordinator.dart' as _i490;
import '../routing/coordinators/app_signin_coordinator.dart' as _i384;
import '../routing/coordinators/app_splash_coordinator.dart' as _i190;
import '../routing/go_router/go_router_navigation_executor.dart' as _i758;
import '../routing/go_router/go_router_route_visibility.dart' as _i368;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> initAppDependencies({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    await _i668.CasacrewCorePackageModule().init(gh);
    await _i80.CasacrewLocalPackageModule().init(gh);
    await _i145.CasacrewNetworkPackageModule().init(gh);
    await _i19.CasacrewDataPackageModule().init(gh);
    await _i847.CasacrewHomePackageModule().init(gh);
    await _i997.CasacrewSplashPackageModule().init(gh);
    await _i13.CasacrewSigninPackageModule().init(gh);
    await _i313.CasacrewAmministrazionePackageModule().init(gh);
    await _i909.CasacrewCrewPackageModule().init(gh);
    await _i1053.CasacrewProfilePackageModule().init(gh);
    await _i974.CasacrewDebugPackageModule().init(gh);
    gh.lazySingleton<_i282.AppRouter>(
      () => _i282.AppRouter(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i378.CrewCoordinator>(() => _i676.AppCrewCoordinator());
    gh.lazySingleton<_i153.ProfileCoordinator>(
      () => _i490.AppProfileCoordinator(),
    );
    gh.lazySingleton<_i119.NavigationExecutor>(
      () => const _i758.GoRouterNavigationExecutor(),
    );
    gh.lazySingleton<_i671.SigninCoordinator>(
      () => _i384.AppSigninCoordinator(),
    );
    gh.lazySingleton<_i98.DebugCoordinator>(() => _i1015.AppDebugCoordinator());
    gh.lazySingleton<_i235.AmministrazioneCoordinator>(
      () => _i78.AppAmministrazioneCoordinator(),
    );
    gh.lazySingleton<_i203.HomeCoordinator>(() => _i618.AppHomeCoordinator());
    gh.lazySingleton<_i345.SplashCoordinator>(
      () => _i190.AppSplashCoordinator(),
    );
    gh.lazySingleton<_i119.RouteVisibility>(
      () => _i368.GoRouterRouteVisibility(gh<_i282.AppRouter>()),
    );
    gh.lazySingleton<_i742.ShareLinkService>(
      () => _i742.ShareLinkService(
        gh<_i282.AppRouter>(),
        gh<_i139.SessionRepository>(),
      ),
      dispose: (i) => i.dispose(),
    );
    return this;
  }
}

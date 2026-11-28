//@GeneratedMicroModule;CasacrewSplashPackageModule;package:casacrew_splash/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_core/casacrew_core.dart' as _i668;
import 'package:casacrew_domain/casacrew_domain.dart' as _i139;
import 'package:casacrew_navigation/casacrew_navigation.dart' as _i119;
import 'package:casacrew_splash/src/di/injection.dart' as _i655;
import 'package:casacrew_splash/src/presentation/splash_view/viewmodel/splash_viewmodel.dart'
    as _i1007;
import 'package:casacrew_splash/src/routing/splash_coordinator.dart' as _i542;
import 'package:casacrew_splash/src/routing/splash_routing_module.dart'
    as _i581;
import 'package:injectable/injectable.dart' as _i526;

class CasacrewSplashPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final splashInjectionModule = _$SplashInjectionModule();
    gh.factory<_i1007.SplashViewModel>(
        () => splashInjectionModule.splashViewModel(
              gh<_i542.SplashCoordinator>(),
              gh<_i668.ConnectivityService>(),
              gh<_i139.SessionRepository>(),
            ));
    gh.lazySingleton<_i119.NavigationGraph>(
      () => _i581.SplashRoutingModule(),
      instanceName: 'splash',
    );
  }
}

class _$SplashInjectionModule extends _i655.SplashInjectionModule {}

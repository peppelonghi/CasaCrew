//@GeneratedMicroModule;CasacrewDebugPackageModule;package:casacrew_debug/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_core/casacrew_core.dart' as _i668;
import 'package:casacrew_debug/src/di/injection.dart' as _i923;
import 'package:casacrew_debug/src/presentation/debug_view/viewmodel/debug_viewmodel.dart'
    as _i180;
import 'package:casacrew_debug/src/routing/debug_coordinator.dart' as _i420;
import 'package:casacrew_debug/src/routing/debug_routing_module.dart' as _i487;
import 'package:casacrew_navigation/casacrew_navigation.dart' as _i119;
import 'package:injectable/injectable.dart' as _i526;

class CasacrewDebugPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final debugInjectionModule = _$DebugInjectionModule();
    gh.lazySingleton<_i119.NavigationGraph>(
      () => _i487.DebugRoutingModule(),
      instanceName: 'debug',
    );
    gh.factory<_i180.DebugViewModel>(() => debugInjectionModule.debugViewModel(
          gh<_i668.ConnectivityService>(),
          gh<_i420.DebugCoordinator>(),
        ));
  }
}

class _$DebugInjectionModule extends _i923.DebugInjectionModule {}

//@GeneratedMicroModule;CasacrewCorePackageModule;package:casacrew_core/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_core/src/di/casacrew_core_module.dart' as _i513;
import 'package:casacrew_core/src/network/connectivity_service.dart' as _i119;
import 'package:casacrew_core/src/network/network_execution_handler.dart'
    as _i807;
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:injectable/injectable.dart' as _i526;

class CasacrewCorePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final casacrewCoreModule = _$CasacrewCoreModule();
    gh.lazySingleton<_i895.Connectivity>(() => casacrewCoreModule.connectivity);
    gh.lazySingleton<_i119.ConnectivityService>(
        () => _i119.ConnectivityService(gh<_i895.Connectivity>()));
    gh.lazySingleton<_i807.NetworkExecutionHandler>(() =>
        _i807.NetworkExecutionHandlerImpl(gh<_i119.ConnectivityService>()));
  }
}

class _$CasacrewCoreModule extends _i513.CasacrewCoreModule {}

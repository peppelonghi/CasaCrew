//@GeneratedMicroModule;CasacrewProfilePackageModule;package:casacrew_profile/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_core/casacrew_core.dart' as _i668;
import 'package:casacrew_domain/casacrew_domain.dart' as _i139;
import 'package:casacrew_navigation/casacrew_navigation.dart' as _i119;
import 'package:casacrew_profile/src/di/injection.dart' as _i880;
import 'package:casacrew_profile/src/presentation/profile_view/viewmodel/profile_viewmodel.dart'
    as _i213;
import 'package:casacrew_profile/src/routing/profile_routing_module.dart'
    as _i285;
import 'package:injectable/injectable.dart' as _i526;

class CasacrewProfilePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final profileInjectionModule = _$ProfileInjectionModule();
    gh.factory<_i213.ProfileViewModel>(
        () => profileInjectionModule.profileViewModel(
              gh<_i668.ConnectivityService>(),
              gh<_i139.ProfileRepository>(),
              gh<_i139.SignatureRepository>(),
            ));
    gh.lazySingleton<_i119.NavigationGraph>(
      () => _i285.ProfileRoutingModule(),
      instanceName: 'profile',
    );
  }
}

class _$ProfileInjectionModule extends _i880.ProfileInjectionModule {}

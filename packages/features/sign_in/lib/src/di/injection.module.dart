//@GeneratedMicroModule;CasacrewSigninPackageModule;package:casacrew_signin/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_core/casacrew_core.dart' as _i668;
import 'package:casacrew_domain/casacrew_domain.dart' as _i139;
import 'package:casacrew_navigation/casacrew_navigation.dart' as _i119;
import 'package:casacrew_signin/casacrew_signin.dart' as _i671;
import 'package:casacrew_signin/src/di/injection.dart' as _i443;
import 'package:casacrew_signin/src/presentation/sign_up/viewmodel/sign_up_viewmodel.dart'
    as _i101;
import 'package:casacrew_signin/src/presentation/signin_view/viewmodel/signin_viewmodel.dart'
    as _i981;
import 'package:casacrew_signin/src/routing/signin_routing_module.dart'
    as _i741;
import 'package:injectable/injectable.dart' as _i526;

class CasacrewSigninPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final signinInjectionModule = _$SigninInjectionModule();
    gh.lazySingleton<_i119.NavigationGraph>(
      () => _i741.SigninRoutingModule(),
      instanceName: 'signin',
    );
    gh.factory<_i981.SigninViewModel>(
        () => signinInjectionModule.signinViewModel(
              gh<_i668.ConnectivityService>(),
              gh<_i139.SessionRepository>(),
              gh<_i139.AuthStrategyFactory>(),
              gh<_i671.SigninCoordinator>(),
            ));
    gh.factory<_i101.SignUpViewModel>(
        () => signinInjectionModule.signUpViewModel(
              gh<_i668.ConnectivityService>(),
              gh<_i139.SessionRepository>(),
              gh<_i671.SigninCoordinator>(),
            ));
  }
}

class _$SigninInjectionModule extends _i443.SigninInjectionModule {}

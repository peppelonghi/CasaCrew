//@GeneratedMicroModule;CasacrewAmministrazionePackageModule;package:casacrew_amministrazione/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_amministrazione/src/di/injection.dart' as _i605;
import 'package:casacrew_amministrazione/src/presentation/amministrazione_view/viewmodel/amministrazione_viewmodel.dart'
    as _i705;
import 'package:casacrew_amministrazione/src/routing/amministrazione_routing_module.dart'
    as _i456;
import 'package:casacrew_core/casacrew_core.dart' as _i668;
import 'package:casacrew_domain/casacrew_domain.dart' as _i139;
import 'package:casacrew_navigation/casacrew_navigation.dart' as _i119;
import 'package:injectable/injectable.dart' as _i526;

class CasacrewAmministrazionePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final amministrazioneInjectionModule = _$AmministrazioneInjectionModule();
    gh.factory<_i705.AmministrazioneViewModel>(
        () => amministrazioneInjectionModule.amministrazioneViewModel(
              gh<_i139.OrganizationRepository>(),
              gh<_i139.InvitationRepository>(),
              gh<_i668.ConnectivityService>(),
            ));
    gh.lazySingleton<_i119.NavigationGraph>(
      () => _i456.AmministrazioneRoutingModule(),
      instanceName: 'amministrazione',
    );
  }
}

class _$AmministrazioneInjectionModule
    extends _i605.AmministrazioneInjectionModule {}

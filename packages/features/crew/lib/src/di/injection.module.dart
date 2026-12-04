//@GeneratedMicroModule;CasacrewCrewPackageModule;package:casacrew_crew/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_core/casacrew_core.dart' as _i668;
import 'package:casacrew_crew/src/di/injection.dart' as _i895;
import 'package:casacrew_crew/src/presentation/crew_member_edit/viewmodel/crew_member_edit_viewmodel.dart'
    as _i739;
import 'package:casacrew_crew/src/presentation/crew_task/viewmodel/crew_task_viewmodel.dart'
    as _i772;
import 'package:casacrew_crew/src/routing/crew_routing_module.dart' as _i661;
import 'package:casacrew_domain/casacrew_domain.dart' as _i139;
import 'package:casacrew_navigation/casacrew_navigation.dart' as _i119;
import 'package:injectable/injectable.dart' as _i526;

class CasacrewCrewPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final crewInjectionModule = _$CrewInjectionModule();
    gh.lazySingleton<_i119.NavigationGraph>(
      () => _i661.CrewRoutingModule(),
      instanceName: 'crew',
    );
    gh.factory<_i739.CrewMemberEditViewModel>(
        () => crewInjectionModule.crewMemberEditViewModel(
              gh<_i139.CrewRepository>(),
              gh<_i668.ConnectivityService>(),
            ));
    gh.factory<_i772.CrewTaskViewModel>(
        () => crewInjectionModule.crewTaskViewModel(
              gh<_i139.CrewRepository>(),
              gh<_i139.DraftRepository>(),
              gh<_i139.CrewTaskRunner>(),
              gh<_i668.ConnectivityService>(),
            ));
  }
}

class _$CrewInjectionModule extends _i895.CrewInjectionModule {}

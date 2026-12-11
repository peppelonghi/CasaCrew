//@GeneratedMicroModule;CasacrewAssistantPackageModule;package:casacrew_assistant/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:casacrew_assistant/src/data/on_device_ai/on_device_ai_repository_impl.dart'
    as _i266;
import 'package:casacrew_assistant/src/data/platinotto/topic_post_repository_impl.dart'
    as _i341;
import 'package:casacrew_assistant/src/data/team/caption_writer_impl.dart'
    as _i879;
import 'package:casacrew_assistant/src/data/team/crew_data_module.dart'
    as _i138;
import 'package:casacrew_assistant/src/data/team/crew_local_datasource.dart'
    as _i863;
import 'package:casacrew_assistant/src/data/team/crew_repository_impl.dart'
    as _i13;
import 'package:casacrew_assistant/src/di/injection.dart' as _i798;
import 'package:casacrew_assistant/src/domain/domain.dart' as _i639;
import 'package:casacrew_assistant/src/presentation/crew_member_edit/viewmodel/crew_member_edit_viewmodel.dart'
    as _i508;
import 'package:casacrew_assistant/src/presentation/crew_task/viewmodel/crew_task_viewmodel.dart'
    as _i1072;
import 'package:casacrew_assistant/src/presentation/nano_probe/viewmodel/nano_probe_viewmodel.dart'
    as _i139;
import 'package:casacrew_assistant/src/presentation/platinotto_chat/viewmodel/platinotto_chat_viewmodel.dart'
    as _i939;
import 'package:casacrew_assistant/src/routing/assistant_routing_module.dart'
    as _i643;
import 'package:casacrew_core/casacrew_core.dart' as _i668;
import 'package:casacrew_domain/casacrew_domain.dart' as _i139;
import 'package:casacrew_navigation/casacrew_navigation.dart' as _i119;
import 'package:casacrew_network/casacrew_network.dart' as _i145;
import 'package:casacrew_on_device_ai/casacrew_on_device_ai.dart' as _i847;
import 'package:injectable/injectable.dart' as _i526;
import 'package:uuid/uuid.dart' as _i706;

class CasacrewAssistantPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final assistantInjectionModule = _$AssistantInjectionModule();
    final crewDataModule = _$CrewDataModule();
    gh.lazySingleton<_i706.Uuid>(() => assistantInjectionModule.uuid);
    gh.lazySingleton<_i847.OnDeviceModel>(
        () => assistantInjectionModule.onDeviceModel);
    gh.lazySingleton<_i863.CrewLocalDataSource>(
        () => _i863.CrewLocalDataSourceImpl());
    gh.lazySingleton<_i139.CrewRepository>(() => _i13.CrewRepositoryImpl(
        localDataSource: gh<_i863.CrewLocalDataSource>()));
    gh.lazySingleton<_i119.NavigationGraph>(
      () => _i643.AssistantRoutingModule(),
      instanceName: 'assistant',
    );
    gh.lazySingleton<_i639.CrewTaskRunner>(() => crewDataModule.crewTaskRunner(
          gh<_i145.PropertyTextApiClient>(),
          gh<_i139.DraftRepository>(),
        ));
    gh.lazySingleton<_i139.TopicPostRepository>(
        () => _i341.TopicPostRepositoryImpl(
              gh<_i145.TopicPostApiClient>(),
              uuid: gh<_i706.Uuid>(),
            ));
    gh.factory<_i508.CrewMemberEditViewModel>(
        () => assistantInjectionModule.crewMemberEditViewModel(
              gh<_i139.CrewRepository>(),
              gh<_i668.ConnectivityService>(),
            ));
    gh.lazySingleton<_i639.OnDeviceAiRepository>(
        () => _i266.OnDeviceAiRepositoryImpl(gh<_i847.OnDeviceModel>()));
    gh.lazySingleton<_i639.SaveCaption>(() =>
        assistantInjectionModule.saveCaption(gh<_i139.DraftRepository>()));
    gh.lazySingleton<_i139.CaptionWriter>(() => _i879.CaptionWriterImpl(
          gh<_i639.CrewTaskRunner>(),
          gh<_i139.CrewRepository>(),
        ));
    gh.factory<_i1072.CrewTaskViewModel>(
        () => assistantInjectionModule.crewTaskViewModel(
              gh<_i139.CrewRepository>(),
              gh<_i139.DraftRepository>(),
              gh<_i639.CrewTaskRunner>(),
              gh<_i668.ConnectivityService>(),
            ));
    gh.lazySingleton<_i639.PlatinottoManager>(
        () => assistantInjectionModule.platinottoManager(
              gh<_i639.CrewTaskRunner>(),
              gh<_i139.CrewRepository>(),
              gh<_i139.DraftRepository>(),
              gh<_i139.SessionRepository>(),
              gh<_i639.SaveCaption>(),
              gh<_i139.TopicPostRepository>(),
            ));
    gh.factory<_i139.NanoProbeViewModel>(
        () => assistantInjectionModule.nanoProbeViewModel(
              gh<_i847.OnDeviceModel>(),
              gh<_i139.DraftRepository>(),
              gh<_i139.CrewRepository>(),
              gh<_i639.CrewTaskRunner>(),
              gh<_i139.TopicPostRepository>(),
            ));
    gh.lazySingleton<_i639.PrepareOnDeviceAi>(
        () => assistantInjectionModule.prepareOnDeviceAi(
              gh<_i639.OnDeviceAiRepository>(),
              gh<_i668.ConnectivityService>(),
            ));
    gh.factory<_i939.PlatinottoChatViewModel>(() => assistantInjectionModule
        .platinottoChatViewModel(gh<_i639.PlatinottoManager>()));
  }
}

class _$AssistantInjectionModule extends _i798.AssistantInjectionModule {}

class _$CrewDataModule extends _i138.CrewDataModule {}

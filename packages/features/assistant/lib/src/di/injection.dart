import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_on_device_ai/casacrew_on_device_ai.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../domain/domain.dart';
import '../presentation/crew_member_edit/viewmodel/crew_member_edit_viewmodel.dart';
import '../presentation/crew_task/viewmodel/crew_task_viewmodel.dart';
import '../presentation/nano_probe/viewmodel/nano_probe_viewmodel.dart';
import '../presentation/platinotto_chat/viewmodel/platinotto_chat_viewmodel.dart';

@InjectableInit.microPackage()
void generateAssistantModule() {}

/// DI del modulo. I repository (`@LazySingleton(as: …)`) si registrano da
/// soli dalle loro classi in `data/`; qui ci sono le classi del domain, che
/// non conoscono injectable, e i ViewModel.
@module
abstract class AssistantInjectionModule {
  @lazySingleton
  Uuid get uuid => const Uuid();

  // --- Didascalie -------------------------------------------------------------

  /// Un solo punto che salva la didascalia nella bozza (Platinotto e Attività).
  @lazySingleton
  SaveCaption saveCaption(DraftRepository draftRepository) =>
      SaveCaption(draftRepository);

  // --- Platinotto ------------------------------------------------------------

  /// Uno per utente loggato: al logout (sessione `null`) si azzera da solo.
  @lazySingleton
  PlatinottoManager platinottoManager(
    CrewTaskRunner runner,
    CrewRepository crewRepository,
    DraftRepository draftRepository,
    SessionRepository sessionRepository,
    SaveCaption saveCaption,
    TopicPostRepository topicPosts,
  ) => PlatinottoManager(
    const RuleBasedPlatinottoInterpreter(),
    runner,
    crewRepository,
    draftRepository,
    resetOn: sessionRepository.watchSession().where((s) => s == null),
    saveCaption: saveCaption,
    topicPosts: topicPosts,
  );

  @injectable
  PlatinottoChatViewModel platinottoChatViewModel(PlatinottoManager manager) =>
      PlatinottoChatViewModel(manager);

  // --- Team ------------------------------------------------------------------

  @injectable
  CrewTaskViewModel crewTaskViewModel(
    CrewRepository crewRepository,
    DraftRepository draftRepository,
    CrewTaskRunner runner,
    ConnectivityService connectivityService,
  ) => CrewTaskViewModel(
    crewRepository,
    draftRepository,
    runner,
    connectivityService,
  );

  @injectable
  CrewMemberEditViewModel crewMemberEditViewModel(
    CrewRepository crewRepository,
    ConnectivityService connectivityService,
  ) => CrewMemberEditViewModel(crewRepository, connectivityService);

  // --- AI sul dispositivo ----------------------------------------------------

  /// Gemini Nano su Android (binding JNIgen), «non supportato» altrove.
  @lazySingleton
  OnDeviceModel get onDeviceModel => createOnDeviceModel();

  /// Uno solo per avvio: lo chiama la app all'avvio (download silenzioso).
  @lazySingleton
  PrepareOnDeviceAi prepareOnDeviceAi(
    OnDeviceAiRepository repository,
    ConnectivityService connectivityService,
  ) => PrepareOnDeviceAi(repository, connectivityService);

  @injectable
  NanoProbeViewModel nanoProbeViewModel(
    OnDeviceModel nano,
    DraftRepository drafts,
    CrewRepository crew,
    CrewTaskRunner runner,
    TopicPostRepository topicPosts,
  ) => NanoProbeViewModel(nano, drafts, crew, runner, topicPosts);
  // MASON: screen-viewmodels (assistant)
}

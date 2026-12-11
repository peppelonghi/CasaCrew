import 'package:flutter/widgets.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../presentation/crew_member_edit/screen/crew_member_edit_screen.dart';
import '../presentation/crew_member_edit/viewmodel/crew_member_edit_viewmodel.dart';
import '../presentation/crew_task/screen/crew_task_screen.dart';
import '../presentation/crew_task/viewmodel/crew_task_viewmodel.dart';
import '../presentation/nano_probe/screen/nano_probe_screen.dart';
import '../presentation/nano_probe/viewmodel/nano_probe_viewmodel.dart';
import '../presentation/platinotto_chat/panel/platinotto_chat_panel.dart';
import '../presentation/platinotto_chat/viewmodel/platinotto_chat_viewmodel.dart';
import 'crew_args.dart';

const String kAssistantGraphName = 'assistant';

/// Le schermate del modulo assistant. Non hanno una tab: si aprono sopra la
/// shell. La app le collega alle altre feature tramite i loro coordinator
/// (`HomeCoordinator`, `DebugCoordinator`): nessuna feature importa questo
/// modulo.
@LazySingleton(as: NavigationGraph)
@Named(kAssistantGraphName)
class AssistantRoutingModule implements NavigationGraph {
  static const String pathCrewTask = '/crew/task';
  static const String pathCrewMemberEdit = '/crew/member';
  static const String pathNanoProbe = '/assistant/nano';

  /// La chat di Platinotto: bottom sheet sul telefono, dialog sugli schermi larghi. Restituisce la bozza da
  /// aprire nello Studio, se Platinotto ne ha preparata una.
  static Future<Draft?> openChat(BuildContext context) =>
      PlatinottoChatPanel.show(
        context,
        create: () => GetIt.I<PlatinottoChatViewModel>(),
      );

  /// Un'attività con un membro della squadra. Argomenti: [CrewTaskArgs], o
  /// argomenti di un'altra feature registrati in `NavigationArgsRegistry`.
  static final crewTaskNode = GraphNode(
    path: pathCrewTask,
    builder: (context, routeContext) => ViewModelProvider<CrewTaskViewModel>.withBuilder(
      create: () => GetIt.I<CrewTaskViewModel>(),
      arguments: NavigationArgsRegistry.tryTransform<CrewTaskArgs>(
        routeContext.arguments,
      ),
      builder: (_, viewModel) => CrewTaskScreen(viewModel: viewModel),
    ),
  );

  /// La modifica di un membro. Argomenti: [CrewMemberArgs], come sopra.
  static final crewMemberEditNode = GraphNode(
    path: pathCrewMemberEdit,
    builder: (context, routeContext) =>
        ViewModelProvider<CrewMemberEditViewModel>.withBuilder(
          create: () => GetIt.I<CrewMemberEditViewModel>(),
          arguments: NavigationArgsRegistry.tryTransform<CrewMemberArgs>(
            routeContext.arguments,
          ),
          builder: (_, viewModel) => CrewMemberEditScreen(viewModel: viewModel),
        ),
  );
  /// Prova di Gemini Nano sul dispositivo (dal menu Debug).
  static final nanoProbeNode = GraphNode(
    path: pathNanoProbe,
    builder: (context, routeContext) =>
        ViewModelProvider<NanoProbeViewModel>.withBuilder(
          create: () => GetIt.I<NanoProbeViewModel>(),
          builder: (_, viewModel) => NanoProbeScreen(viewModel: viewModel),
        ),
  );
  // MASON: screen-nodes (assistant)

  @override
  List<GraphNode> get nodes => [
    crewTaskNode,
    crewMemberEditNode,
    nanoProbeNode,
    // MASON: screen-nodes-list (assistant)
  ];

  @override
  ShellGraphBuilder? get shellBuilder => null;

  @override
  List<GraphNode> get rootNodes => const [];
}

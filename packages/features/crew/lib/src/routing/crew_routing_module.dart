import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../presentation/crew_member_edit/screen/crew_member_edit_screen.dart';
import '../presentation/crew_member_edit/viewmodel/crew_member_edit_viewmodel.dart';
import '../presentation/crew_task/screen/crew_task_screen.dart';
import '../presentation/crew_task/viewmodel/crew_task_viewmodel.dart';
import 'crew_args.dart';

const String kCrewGraphName = 'crew';

/// Le schermate della feature crew. Non hanno una tab: si aprono sopra la
/// shell, dal tab Team della home (via `HomeCoordinator`) o da altre schermate
/// di crew.
@LazySingleton(as: NavigationGraph)
@Named(kCrewGraphName)
class CrewRoutingModule implements NavigationGraph {
  static const String pathCrewTask = '/crew/task';
  static const String pathCrewMemberEdit = '/crew/member';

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
  // MASON: screen-nodes (crew)

  @override
  List<GraphNode> get nodes => [
    crewTaskNode,
    crewMemberEditNode,
    // MASON: screen-nodes-list (crew)
  ];

  @override
  ShellGraphBuilder? get shellBuilder => null;

  @override
  List<GraphNode> get rootNodes => const [];
}

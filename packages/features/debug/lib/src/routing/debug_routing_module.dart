import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../presentation/debug_view/screen/debug_screen.dart';
import '../presentation/debug_view/viewmodel/debug_viewmodel.dart';

const String kDebugGraphName = 'debug';

@LazySingleton(as: NavigationGraph)
@Named(kDebugGraphName)
class DebugRoutingModule implements NavigationGraph {
  static const String pathDebug = '/debug';
  static final debugNode = GraphNode(
    path: pathDebug,
    builder: (context, routeContext) => ViewModelProvider<DebugViewModel>.withBuilder(
      create: () => GetIt.I<DebugViewModel>(),
      builder: (_, viewModel) => DebugScreen(viewModel: viewModel),
    ),
    isStartDestination: true,
  );
  // MASON: screen-nodes (debug)

  @override
  List<GraphNode> get nodes => [
    debugNode,
    // MASON: screen-nodes-list (debug)
  ];

  @override
  ShellGraphBuilder? get shellBuilder => null;

  @override
  List<GraphNode> get rootNodes => const [];
}

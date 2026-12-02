import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../presentation/profile_view/screen/profile_screen.dart';
import '../presentation/profile_view/viewmodel/profile_viewmodel.dart';

const String kProfileGraphName = 'profile';

@LazySingleton(as: NavigationGraph)
@Named(kProfileGraphName)
class ProfileRoutingModule implements NavigationGraph {
  static const String pathProfile = '/profile';
  static final profileNode = GraphNode(
    path: pathProfile,
    builder: (context, routeContext) => ViewModelProvider<ProfileViewModel>.withBuilder(
      create: () => GetIt.I<ProfileViewModel>(),
      builder: (_, viewModel) => ProfileScreen(viewModel: viewModel),
    ),
    isStartDestination: true,
  );
  // MASON: screen-nodes (profile)

  @override
  List<GraphNode> get nodes => [
    profileNode,
    // MASON: screen-nodes-list (profile)
  ];

  @override
  ShellGraphBuilder? get shellBuilder => null;

  @override
  List<GraphNode> get rootNodes => const [];
}

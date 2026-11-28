import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../presentation/home_shell/screen/home_shell_screen.dart';
import '../presentation/home_shell/viewmodel/home_shell_viewmodel.dart';
import '../presentation/home_view/screen/recenti_screen.dart';
import '../presentation/home_view/viewmodel/home_viewmodel.dart';
import '../presentation/tab_bozze/screen/bozze_screen.dart';
import '../presentation/tab_bozze/viewmodel/bozze_viewmodel.dart';
import '../presentation/tab_studio/screen/studio_screen.dart';
import '../presentation/tab_studio/viewmodel/studio_viewmodel.dart';
import '../presentation/tab_team/screen/team_screen.dart';
import '../presentation/tab_team/viewmodel/team_viewmodel.dart';

const String kHomeGraphName = 'home';

@LazySingleton(as: NavigationGraph)
@Named(kHomeGraphName)
class HomeRoutingModule implements NavigationGraph {
  static const String pathHome = '/home';
  static const String pathTeam = '/home/team';
  static const String pathStudio = '/home/studio';
  static const String pathBozze = '/home/bozze';

  static final homeNode = GraphNode(
    path: pathHome,
    builder: (context, routeContext) =>
        ViewModelProvider<HomeViewModel>.withBuilder(
          create: () => GetIt.I<HomeViewModel>(),
          builder: (_, viewModel) => RecentiScreen(viewModel: viewModel),
        ),
    isStartDestination: true,
  );

  static final teamNode = GraphNode(
    path: pathTeam,
    builder: (context, routeContext) =>
        ViewModelProvider<TeamViewModel>.withBuilder(
          create: () => GetIt.I<TeamViewModel>(),
          builder: (_, viewModel) => TeamScreen(viewModel: viewModel),
        ),
  );

  static final studioNode = GraphNode(
    path: pathStudio,
    builder: (context, routeContext) =>
        ViewModelProvider<StudioViewModel>.withBuilder(
          create: () => GetIt.I<StudioViewModel>(),
          builder: (_, viewModel) => StudioScreen(viewModel: viewModel),
        ),
  );

  static final bozzeNode = GraphNode(
    path: pathBozze,
    builder: (context, routeContext) =>
        ViewModelProvider<BozzeViewModel>.withBuilder(
          create: () => GetIt.I<BozzeViewModel>(),
          builder: (_, viewModel) => BozzeScreen(viewModel: viewModel),
        ),
  );
  // MASON: screen-nodes (home)

  @override
  List<GraphNode> get nodes => [
    homeNode,
    teamNode,
    studioNode,
    bozzeNode,
    // MASON: screen-nodes-list (home)
  ];

  @override
  ShellGraphBuilder? get shellBuilder =>
      (context, routeContext, shell) =>
          ViewModelProvider<HomeShellViewModel>.withBuilder(
            create: () => GetIt.I<HomeShellViewModel>(),
            builder: (_, viewModel) =>
                HomeShellScreen(viewModel: viewModel, shell: shell),
          );

  @override
  List<GraphNode> get rootNodes => const [];
}

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import '../presentation/splash_view/screen/splash_screen.dart';
import '../presentation/splash_view/viewmodel/splash_viewmodel.dart';

/// DI instance-name key for the [NavigationGraph] registered by this module.
const String kSplashGraphName = 'splash';

/// Navigation graph of the splash feature.
@LazySingleton(as: NavigationGraph)
@Named(kSplashGraphName)
class SplashRoutingModule implements NavigationGraph {
  static final splashNode = GraphNode(
    path: '/splash',
    builder: (context, routeContext) => ViewModelProvider<SplashViewModel>.withBuilder(
      create: () => GetIt.I<SplashViewModel>(),
      builder: (_, viewModel) => SplashScreen(viewModel: viewModel),
    ),
    isStartDestination: true,
  );

  @override
  List<GraphNode> get nodes => [splashNode];

  @override
  ShellGraphBuilder? get shellBuilder => null;

  @override
  List<GraphNode> get rootNodes => const [];
}

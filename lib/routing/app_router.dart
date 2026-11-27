import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_splash/casacrew_splash.dart';

import 'go_router/go_router_navigation_adapter.dart';
import 'go_router/navigator_keys.dart';
import 'placeholder_destination.dart';

/// Assembles all feature graphs at the application/router boundary.
@lazySingleton
class AppRouter {
  final GoRouter router;

  AppRouter()
    : router = GoRouter(
        navigatorKey: rootNavigatorKey,
        initialLocation: GetIt.I<NavigationGraph>(
          instanceName: kSplashGraphName,
        ).findStartDestination().path,
        routes: const GoRouterNavigationAdapter().buildRoutes(
          [...GetIt.I.getAll<NavigationGraph>(), _PlaceholderGraph()],
        ),
      );

  @disposeMethod
  void dispose() => router.dispose();
}

class _PlaceholderGraph implements NavigationGraph {
  @override
  List<GraphNode> get nodes => [PlaceholderDestination.node];

  @override
  ShellGraphBuilder? get shellBuilder => null;

  @override
  List<GraphNode> get rootNodes => const [];
}

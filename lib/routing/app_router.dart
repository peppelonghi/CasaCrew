import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/casacrew_home.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_assistant/casacrew_assistant.dart';
import 'package:casacrew_signin/casacrew_signin.dart';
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
        redirect: (context, state) {
          if (state.uri.path == '/login-callback' ||
              state.uri.host == 'login-callback') {
            return SigninRoutingModule.pathSignin;
          }
          final isLoggedIn =
              GetIt.I<SessionRepository>().currentSession != null;
          final path = state.uri.path;
          final isAuthRoute = path.startsWith(SigninRoutingModule.pathSignin);
          final isHomeRoute = path.startsWith(HomeRoutingModule.pathHome);
          if (!isLoggedIn && isHomeRoute) {
            return SigninRoutingModule.pathSignin;
          }
          if (isLoggedIn && isAuthRoute) {
            return HomeRoutingModule.pathHome;
          }
          return null;
        },
        routes: const GoRouterNavigationAdapter().buildRoutes(
          [...GetIt.I.getAll<NavigationGraph>(), _PlaceholderGraph()],
        ),
      ) {
    registerNavigationArgs();
  }

  /// Argomenti che passano da una feature all'altra.
  static void registerNavigationArgs() {
    NavigationArgsRegistry.register<TeamTaskArgs, CrewTaskArgs>(
      (source) => CrewTaskArgs(role: source.role, kind: source.kind),
    );
    NavigationArgsRegistry.register<TeamMemberArgs, CrewMemberArgs>(
      (source) => CrewMemberArgs(source.role),
    );
  }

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

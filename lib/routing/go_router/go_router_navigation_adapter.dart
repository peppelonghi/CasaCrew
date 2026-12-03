import 'package:flutter/material.dart' show MaterialPage;
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import 'navigator_keys.dart';

/// The only conversion from feature-owned route declarations to GoRouter routes.
class GoRouterNavigationAdapter {
  const GoRouterNavigationAdapter();

  List<RouteBase> buildRoutes(Iterable<NavigationGraph> graphs) {
    final routes = <RouteBase>[];
    for (final graph in graphs) {
      if (graph.shellBuilder case final shellBuilder?) {
        routes.add(
          StatefulShellRoute.indexedStack(
            pageBuilder: (context, state, shell) => MaterialPage<void>(
              key: ValueKey(graph.nodes.first.path),
              child: shellBuilder(
                context,
                _routeContext(state),
                _GoRouterNavigationShell(shell),
              ),
            ),
            branches: [
              for (final node in graph.nodes)
                StatefulShellBranch(routes: [_toGoRoute(node)]),
            ],
          ),
        );
      } else {
        routes.addAll(graph.nodes.map(_toGoRoute));
      }
      routes.addAll(graph.rootNodes.map(_toGoRoute));
    }
    return routes;
  }

  GoRoute _toGoRoute(GraphNode node) {
    final transition = _transitionFor(node.transition);
    return GoRoute(
      path: node.path,
      parentNavigatorKey: node.useRootNavigator ? rootNavigatorKey : null,
      pageBuilder: (context, state) {
        final child = node.builder(context, _routeContext(state));
        final pageKey = ValueKey(state.matchedLocation);
        if (transition == null) {
          return MaterialPage<void>(key: pageKey, child: child);
        }
        return CustomTransitionPage<void>(
          key: pageKey,
          child: child,
          transitionsBuilder: transition,
        );
      },
      routes: node.subRoutes.map(_toGoRoute).toList(),
    );
  }

  NavigationRouteContext _routeContext(GoRouterState state) =>
      NavigationRouteContext(
        pathParameters: state.pathParameters,
        queryParameters: state.uri.queryParameters,
        arguments: state.extra,
      );

  RouteTransitionsBuilder? _transitionFor(NavigationTransition transition) {
    switch (transition) {
      case NavigationTransition.styleDefault:
        return null;
      case NavigationTransition.none:
        return (context, animation, secondaryAnimation, child) => child;
      case NavigationTransition.fade:
        return (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child);
      case NavigationTransition.slideFromRight:
        return (
          context,
          animation,
          secondaryAnimation,
          child,
        ) => SlideTransition(
          position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
              .animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
          child: FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          ),
        );
      case NavigationTransition.slideFromBottom:
        return (
          context,
          animation,
          secondaryAnimation,
          child,
        ) => SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
              .animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
          child: child,
        );
    }
  }
}

class _GoRouterNavigationShell extends NavigationShell {
  final StatefulNavigationShell shell;

  const _GoRouterNavigationShell(this.shell);

  @override
  int get currentIndex => shell.currentIndex;

  @override
  void goBranch(int index, {bool initialLocation = false}) =>
      shell.goBranch(index, initialLocation: initialLocation);

  @override
  Widget build(BuildContext context) => shell;
}

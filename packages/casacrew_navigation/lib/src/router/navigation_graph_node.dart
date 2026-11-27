import 'package:flutter/widgets.dart';

/// Router-independent route data supplied to a feature's screen builder.
@immutable
class NavigationRouteContext {
  final Map<String, String> pathParameters;
  final Map<String, String> queryParameters;
  final Object? arguments;

  const NavigationRouteContext({
    this.pathParameters = const {},
    this.queryParameters = const {},
    this.arguments,
  });

  T? argumentsAs<T>() => arguments is T ? arguments as T : null;
}

/// Costruisce la schermata usando il contesto di route indipendente dal router.
typedef NavigationNodeBuilder =
    Widget Function(BuildContext context, NavigationRouteContext routeContext);

/// The app's router adapter translates this intent into a page transition.
enum NavigationTransition {
  styleDefault,
  none,
  fade,
  slideFromRight,
  slideFromBottom,
}

/// Route declaration shared by features and the app's router adapter.
@immutable
class GraphNode {
  final String path;
  final NavigationNodeBuilder builder;
  final bool isStartDestination;
  final List<GraphNode> subRoutes;

  /// Place this route on the root navigator rather than inside a shell branch.
  final bool useRootNavigator;
  final NavigationTransition transition;

  const GraphNode({
    required this.path,
    required this.builder,
    this.isStartDestination = false,
    this.subRoutes = const [],
    this.useRootNavigator = false,
    this.transition = NavigationTransition.styleDefault,
  });

  @override
  String toString() => 'GraphNode(path: $path, isStart: $isStartDestination)';
}

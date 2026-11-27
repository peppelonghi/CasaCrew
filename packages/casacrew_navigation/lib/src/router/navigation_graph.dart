import 'package:flutter/widgets.dart';
import 'navigation_graph_node.dart';

/// Costruisce la UI della shell utilizzando il controller di ramo astratto.
typedef ShellGraphBuilder =
    Widget Function(
      BuildContext context,
      NavigationRouteContext? routeContext,
      NavigationShell navigationShell,
    );

/// Router-neutral shell branch controller and rendered branch content.
abstract class NavigationShell extends StatelessWidget {
  const NavigationShell({super.key});

  int get currentIndex;
  void goBranch(int index, {bool initialLocation = false});
}

/// Contratto del grafo di una feature: nodi, eventuale shell e route radice.
abstract class NavigationGraph {
  List<GraphNode> get nodes;

  ShellGraphBuilder? get shellBuilder => null;

  List<GraphNode> get rootNodes => const [];
}

extension NavigationGraphExtension on NavigationGraph {
  /// Restituisce il nodo marcato come iniziale o, se assente, il primo nodo.
  GraphNode findStartDestination() {
    return nodes.firstWhere(
      (node) => node.isStartDestination,
      orElse: () => nodes.first,
    );
  }
}

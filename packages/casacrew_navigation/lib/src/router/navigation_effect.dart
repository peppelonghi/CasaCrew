import 'package:casacrew_common/casacrew_common.dart' show UiEffect;
import 'navigation_graph_node.dart';
import 'navigation_types.dart';

/// Richiesta one-shot del ViewModel. L’executor applica l’operazione al router concreto.
class NavigationEffect implements UiEffect {
  final GraphNode? node;
  final String? path;
  final NavigationType type;
  final NavigationResult? result;
  final NavigationArgs? extra;
  final void Function(NavigationResult?)? onResult;

  NavigationEffect(
    this.node, {
    this.path,
    this.type = NavigationType.push,
    this.result,
    this.extra,
    this.onResult,
  });

  /// Chiede all’adapter di impostare una nuova destinazione di base.
  factory NavigationEffect.go(GraphNode node, {NavigationArgs? extra}) =>
      NavigationEffect(node, type: NavigationType.go, extra: extra);

  /// Chiede di aprire una destinazione sopra quella corrente.
  factory NavigationEffect.push(GraphNode node, {NavigationArgs? extra}) =>
      NavigationEffect(node, type: NavigationType.push, extra: extra);

  /// Chiede di tornare indietro, con un eventuale risultato.
  factory NavigationEffect.pop({NavigationResult? result}) =>
      NavigationEffect(null, type: NavigationType.pop, result: result);

  /// Chiede di aprire un URL mediante il gestore della piattaforma.
  factory NavigationEffect.external(String url) =>
      NavigationEffect(null, path: url, type: NavigationType.external);
}

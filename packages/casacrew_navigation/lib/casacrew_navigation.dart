/// Navigation arguments and contracts for the Casacrew application.
///
/// This package defines router-neutral contracts between the shell and features.
/// Concrete router implementations belong in the application.
library;

export 'src/router/pending_share_manager.dart';
export 'src/router/navigation_graph.dart';
export 'src/router/navigation_executor.dart';
export 'src/router/route_visibility.dart';

export 'src/router/navigation_effect.dart';
export 'src/router/navigation_graph_node.dart';
export 'src/router/navigation_types.dart';
export 'src/arguments/navigation_args_registry.dart';

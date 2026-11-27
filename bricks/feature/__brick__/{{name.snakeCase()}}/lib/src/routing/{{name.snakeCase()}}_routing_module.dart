import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:{{project_name.snakeCase()}}_design_system/{{project_name.snakeCase()}}_design_system.dart';
import 'package:{{project_name.snakeCase()}}_navigation/{{project_name.snakeCase()}}_navigation.dart';
import '../presentation/{{name.snakeCase()}}_view/screen/{{name.snakeCase()}}_screen.dart';
import '../presentation/{{name.snakeCase()}}_view/viewmodel/{{name.snakeCase()}}_viewmodel.dart';

const String k{{name.pascalCase()}}GraphName = '{{name.snakeCase()}}';

@LazySingleton(as: NavigationGraph)
@Named(k{{name.pascalCase()}}GraphName)
class {{name.pascalCase()}}RoutingModule implements NavigationGraph {
  static const String path{{name.pascalCase()}} = '/{{name.paramCase()}}';
  static final {{name.camelCase()}}Node = GraphNode(
    path: path{{name.pascalCase()}},
    builder: (context, routeContext) => ViewModelProvider<{{name.pascalCase()}}ViewModel>.withBuilder(
      create: () => GetIt.I<{{name.pascalCase()}}ViewModel>(),
      builder: (_, viewModel) => {{name.pascalCase()}}Screen(viewModel: viewModel),
    ),
    isStartDestination: true,
  );
  // MASON: screen-nodes ({{name.snakeCase()}})

  @override
  List<GraphNode> get nodes => [
    {{name.camelCase()}}Node,
    // MASON: screen-nodes-list ({{name.snakeCase()}})
  ];

  @override
  ShellGraphBuilder? get shellBuilder => null;

  @override
  List<GraphNode> get rootNodes => const [];
}

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../presentation/amministrazione_view/screen/amministrazione_screen.dart';
import '../presentation/amministrazione_view/viewmodel/amministrazione_viewmodel.dart';

const String kAmministrazioneGraphName = 'amministrazione';

@LazySingleton(as: NavigationGraph)
@Named(kAmministrazioneGraphName)
class AmministrazioneRoutingModule implements NavigationGraph {
  static const String pathAmministrazione = '/amministrazione';
  static final amministrazioneNode = GraphNode(
    path: pathAmministrazione,
    builder: (context, routeContext) => ViewModelProvider<AmministrazioneViewModel>.withBuilder(
      create: () => GetIt.I<AmministrazioneViewModel>(),
      builder: (_, viewModel) => AmministrazioneScreen(viewModel: viewModel),
    ),
    isStartDestination: true,
  );
  // MASON: screen-nodes (amministrazione)

  @override
  List<GraphNode> get nodes => [
    amministrazioneNode,
    // MASON: screen-nodes-list (amministrazione)
  ];

  @override
  ShellGraphBuilder? get shellBuilder => null;

  @override
  List<GraphNode> get rootNodes => const [];
}

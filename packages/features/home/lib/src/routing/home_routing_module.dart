import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../presentation/draft_detail/screen/draft_detail_screen.dart';
import '../presentation/draft_detail/viewmodel/draft_detail_viewmodel.dart';
import '../presentation/home_shell/screen/home_shell_screen.dart';
import '../presentation/home_shell/viewmodel/home_shell_viewmodel.dart';
import '../presentation/home_view/screen/recenti_screen.dart';
import '../presentation/home_view/viewmodel/home_viewmodel.dart';
import '../presentation/tab_draft/screen/draft_screen.dart';
import '../presentation/tab_draft/viewmodel/draft_viewmodel.dart';
import '../presentation/tab_studio/screen/studio_screen.dart';
import '../presentation/tab_post/screen/post_screen.dart';
import '../presentation/tab_post/viewmodel/post_viewmodel.dart';
import '../presentation/tab_studio/viewmodel/studio_viewmodel.dart';
import '../presentation/tab_team/screen/team_screen.dart';
import '../presentation/tab_team/viewmodel/team_viewmodel.dart';

const String kHomeGraphName = 'home';

/// Argomenti di navigazione per aprire Grafiche o Post con una [Draft]
/// esistente o con `null` per iniziare con i dati dimostrativi.
class StudioDraftArgs extends NavigationArgs {
  const StudioDraftArgs([this.draft]);

  final Draft? draft;
}

@LazySingleton(as: NavigationGraph)
@Named(kHomeGraphName)
class HomeRoutingModule implements NavigationGraph {
  static const String pathHome = '/home';
  static const String pathTeam = '/home/team';
  static const String pathStudio = '/home/studio';
  static const String pathPost = '/home/post';
  static const String pathDraft = '/home/draft';
  static const String pathDraftDetail = '/home/draft/detail';

  static final homeNode = GraphNode(
    path: pathHome,
    builder: (context, routeContext) =>
        ViewModelProvider<HomeViewModel>.withBuilder(
          create: () => GetIt.I<HomeViewModel>(),
          builder: (_, viewModel) => RecentiScreen(viewModel: viewModel),
        ),
    isStartDestination: true,
  );

  static final teamNode = GraphNode(
    path: pathTeam,
    builder: (context, routeContext) =>
        ViewModelProvider<TeamViewModel>.withBuilder(
          create: () => GetIt.I<TeamViewModel>(),
          builder: (_, viewModel) => TeamScreen(viewModel: viewModel),
        ),
  );

  static final studioNode = GraphNode(
    path: pathStudio,
    builder: (context, routeContext) =>
        ViewModelProvider<StudioViewModel>.withBuilder(
          create: () => GetIt.I<StudioViewModel>(),
          arguments: routeContext.arguments,
          builder: (_, viewModel) => StudioScreen(viewModel: viewModel),
        ),
  );

  /// Tab Contenuti social: i post su un argomento ([DraftKind.topic]).
  static final postNode = GraphNode(
    path: pathPost,
    builder: (context, routeContext) =>
        ViewModelProvider<PostViewModel>.withBuilder(
          create: () => GetIt.I<PostViewModel>(),
          arguments: routeContext.arguments,
          builder: (_, viewModel) => PostScreen(viewModel: viewModel),
        ),
  );

  /// Il tab che apre una bozza di tipo [kind].
  static GraphNode studioNodeFor(DraftKind kind) => switch (kind) {
    DraftKind.property => studioNode,
    DraftKind.topic => postNode,
  };

  static final draftNode = GraphNode(
    path: pathDraft,
    builder: (context, routeContext) =>
        ViewModelProvider<DraftViewModel>.withBuilder(
          create: () => GetIt.I<DraftViewModel>(),
          builder: (_, viewModel) => DraftScreen(viewModel: viewModel),
        ),
  );
  // MASON: screen-nodes (home)

  @override
  List<GraphNode> get nodes => [
    homeNode,
    teamNode,
    studioNode,
    postNode,
    draftNode,
    // MASON: screen-nodes-list (home)
  ];

  @override
  ShellGraphBuilder? get shellBuilder =>
      (context, routeContext, shell) =>
          ViewModelProvider<HomeShellViewModel>.withBuilder(
            create: () => GetIt.I<HomeShellViewModel>(),
            builder: (_, viewModel) =>
                HomeShellScreen(viewModel: viewModel, shell: shell),
          );

  static final draftDetailNode = GraphNode(
    path: pathDraftDetail,
    builder: (context, routeContext) =>
        ViewModelProvider<DraftDetailViewModel>.withBuilder(
          create: () => GetIt.I<DraftDetailViewModel>(),
          arguments: routeContext.arguments,
          builder: (_, viewModel) => DraftDetailScreen(viewModel: viewModel),
        ),
  );

  @override
  List<GraphNode> get rootNodes => [draftDetailNode];
}

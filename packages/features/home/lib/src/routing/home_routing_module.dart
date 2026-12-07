import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../presentation/draft_detail/screen/draft_detail_screen.dart';
import '../presentation/draft_detail/viewmodel/draft_detail_viewmodel.dart';
import '../presentation/home_shell/screen/home_shell_screen.dart';
import '../presentation/home_shell/viewmodel/home_shell_viewmodel.dart';
import '../presentation/platinotto_chat/viewmodel/platinotto_chat_viewmodel.dart';
import '../presentation/tab_agenda/screen/agenda_screen.dart';
import '../presentation/tab_agenda/viewmodel/agenda_viewmodel.dart';
import '../presentation/tab_recent/screen/recent_screen.dart';
import '../presentation/tab_recent/viewmodel/recent_viewmodel.dart';
import '../presentation/tab_draft/screen/draft_screen.dart';
import '../presentation/tab_draft/viewmodel/draft_viewmodel.dart';
import '../presentation/tab_studio/screen/studio_screen.dart';
import '../presentation/tab_post/screen/post_screen.dart';
import '../presentation/tab_post/viewmodel/post_viewmodel.dart';
import '../presentation/tab_studio/viewmodel/studio_viewmodel.dart';
import '../presentation/tab_team/screen/team_screen.dart';
import '../presentation/tab_team/viewmodel/team_viewmodel.dart';
import 'supported_listing_domain.dart';

const String kHomeGraphName = 'home';

/// Argomenti di navigazione per aprire Grafiche o Post con una [Draft]
/// esistente, con un [importUrl] condiviso da browser, oppure con `null` per
/// iniziare con i dati dimostrativi.
class StudioDraftArgs extends NavigationArgs {
  const StudioDraftArgs([this.draft, this.importUrl]);

  final Draft? draft;
  final String? importUrl;

  @override
  StudioDraftArgs copyWithQuery(Map<String, String> query) {
    final shared = extractSharedHttpUrl(query['url'] ?? query['text']);
    debugPrint(
      'Casacrew --> [StudioDraftArgs] copyWithQuery query=$query -> importUrl=$shared',
    );
    if (shared == null) return this;
    return StudioDraftArgs(draft, shared);
  }
}

@LazySingleton(as: NavigationGraph)
@Named(kHomeGraphName)
class HomeRoutingModule implements NavigationGraph {
  static const String pathHome = '/home';
  static const String pathTeam = '/home/team';
  static const String pathStudio = '/home/studio';
  static const String pathPost = '/home/post';
  static const String pathDraft = '/home/draft';
  static const String pathAgenda = '/home/agenda';
  static const String pathDraftDetail = '/home/draft/detail';

  static final homeNode = GraphNode(
    path: pathHome,
    builder: (context, routeContext) =>
        ViewModelProvider<RecentViewModel>.withBuilder(
          create: () => GetIt.I<RecentViewModel>(),
          builder: (_, viewModel) => RecentScreen(viewModel: viewModel),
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
    builder: (context, routeContext) {
      final hasArgs =
          routeContext.arguments != null ||
          routeContext.queryParameters.isNotEmpty;
      final args = hasArgs
          ? NavigationArgsRegistry.transform<StudioDraftArgs>(
              routeContext.arguments,
              queryParameters: routeContext.queryParameters,
              fallback: () => const StudioDraftArgs(),
            )
          : null;
      return ViewModelProvider<StudioViewModel>.withBuilder(
        create: () => GetIt.I<StudioViewModel>(),
        arguments: args,
        builder: (_, viewModel) => StudioScreen(viewModel: viewModel),
      );
    },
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

  static final agendaNode = GraphNode(
    path: pathAgenda,
    builder: (context, routeContext) =>
        ViewModelProvider<AgendaViewModel>.withBuilder(
          create: () => GetIt.I<AgendaViewModel>(),
          builder: (_, viewModel) => AgendaScreen(viewModel: viewModel),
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
    agendaNode,
    // MASON: screen-nodes-list (home)
  ];

  @override
  ShellGraphBuilder? get shellBuilder =>
      (context, routeContext, shell) =>
          ViewModelProvider<HomeShellViewModel>.withBuilder(
            create: () => GetIt.I<HomeShellViewModel>(),
            builder: (_, viewModel) => HomeShellScreen(
              viewModel: viewModel,
              shell: shell,
              createPlatinottoViewModel: () =>
                  GetIt.I<PlatinottoChatViewModel>(),
            ),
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

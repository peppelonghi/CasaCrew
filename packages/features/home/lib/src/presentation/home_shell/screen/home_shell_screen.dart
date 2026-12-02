import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../event/home_shell_event.dart';
import '../uimodel/home_shell_state.dart';
import '../viewmodel/home_shell_viewmodel.dart';

/// Rami dello shell, nell'ordine dei nodi di `HomeRoutingModule`.
enum HomeBranch {
  recent(icon: Icons.home_outlined),
  team(icon: Icons.group_outlined),
  studio(icon: Icons.photo_outlined),
  post(icon: Icons.edit_note_outlined, inBottomNav: false),
  drafts(icon: Icons.description_outlined);

  const HomeBranch({required this.icon, this.inBottomNav = true});

  final IconData icon;
  final bool inBottomNav;

  String getTabLabel(HomeLocalizations l10n, {bool compact = false}) =>
      switch (this) {
        HomeBranch.recent => l10n.tabRecenti,
        HomeBranch.team => l10n.tabTeam,
        HomeBranch.studio => compact ? l10n.tabStudioShort : l10n.tabStudio,
        HomeBranch.post => l10n.tabPost,
        HomeBranch.drafts => l10n.tabBozze,
      };

  CrewNavItem toNavItem(HomeLocalizations l10n, {bool compact = false}) =>
      CrewNavItem(label: getTabLabel(l10n, compact: compact), icon: icon);
}

/// Home shell hosting the persistent bottom navigation (compact) or sidebar
/// (medium/expanded) around the active [NavigationShell] branch.
class HomeShellScreen
    extends BaseScreen<HomeShellViewModel, UiState<HomeShellData>, HomeShellIntent> {
  HomeShellScreen({
    super.key,
    required HomeShellViewModel viewModel,
    required NavigationShell shell,
  }) : super(
         viewModel: viewModel,
         safeAreaTop: false,
         safeAreaBottom: false,
         screenPadding: EdgeInsets.zero,
         backgroundBuilder: (_, child) => CrewBackdrop(child: child),
         onEvent: (context, event) =>
             _handleEvent(context, event, viewModel, shell),
         compactBuilder: (context, state, vm, _) => _HomeShellContent(
           shell: shell,
           onOpenMore: () => vm.dispatch(const OpenMoreMenuRequested()),
         ),
       );

  static void _handleEvent(
    BuildContext context,
    UiEvent event,
    HomeShellViewModel viewModel,
    NavigationShell shell,
  ) {
    if (event is! HomeShellEffect) return;
    switch (event) {
      case ShowMoreMenuEffect():
        _showMoreMenuSheet(
          context,
          // Con la barra in basso Post non ha posto: sta qui nel menu.
          showPost: MediaQuery.sizeOf(context).width < CrewBreakpoints.compactMax,
          isPostSelected: shell.currentIndex == HomeBranch.post.index,
          onPost: () => shell.goBranch(
            HomeBranch.post.index,
            initialLocation: shell.currentIndex == HomeBranch.post.index,
          ),
          onSelected: (destination) =>
              viewModel.dispatch(MoreMenuDestinationSelected(destination)),
          onLogout: () => viewModel.dispatch(const LogoutRequested()),
        );
    }
  }

  static void _showMoreMenuSheet(
    BuildContext context, {
    required bool showPost,
    required bool isPostSelected,
    required VoidCallback onPost,
    required void Function(HomeMoreDestination destination) onSelected,
    required VoidCallback onLogout,
  }) {
    final l10n = HomeLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
        child: CrewMoreMenu(
          selectedIndex: showPost && isPostSelected ? 0 : null,
          items: [
            if (showPost)
              CrewNavItem(
                label: l10n.tabPost,
                icon: Icons.edit_note_outlined,
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  onPost();
                },
              ),
            CrewNavItem(
              label: l10n.moreAgenda,
              icon: Icons.calendar_today_outlined,
              onTap: () {
                Navigator.of(sheetContext).pop();
                onSelected(HomeMoreDestination.agenda);
              },
            ),
            CrewNavItem(
              label: l10n.moreMaterials,
              icon: Icons.folder_outlined,
              onTap: () {
                Navigator.of(sheetContext).pop();
                onSelected(HomeMoreDestination.materials);
              },
            ),
            CrewNavItem(
              label: l10n.moreGallery,
              icon: Icons.photo_library_outlined,
              onTap: () {
                Navigator.of(sheetContext).pop();
                onSelected(HomeMoreDestination.gallery);
              },
            ),
            CrewNavItem(
              label: l10n.moreAdmin,
              icon: Icons.tune_rounded,
              onTap: () {
                Navigator.of(sheetContext).pop();
                onSelected(HomeMoreDestination.admin);
              },
            ),
            CrewNavItem(
              label: l10n.moreLogout,
              icon: Icons.logout_rounded,
              onTap: () {
                Navigator.of(sheetContext).pop();
                onLogout();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeShellContent extends StatelessWidget {
  final NavigationShell shell;
  final VoidCallback onOpenMore;

  const _HomeShellContent({
    required this.shell,
    required this.onOpenMore,
  });

  void _go(List<HomeBranch> branches, int position) {
    final branch = branches[position].index;
    shell.goBranch(branch, initialLocation: branch == shell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= CrewBreakpoints.compactMax) {
          const branches = HomeBranch.values;
          return SafeArea(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.all(
                    CasacrewSpacing.kCasacrewSpacingM,
                  ),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: CrewSidebar(
                      items: [for (final b in branches) b.toNavItem(l10n)],
                      selectedIndex: shell.currentIndex,
                      onSelected: (position) => _go(branches, position),
                      moreLabel: l10n.tabMore,
                      onMorePressed: onOpenMore,
                    ),
                  ),
                ),
                Expanded(child: shell),
              ],
            ),
          );
        }

        final branches = [
          for (final b in HomeBranch.values)
            if (b.inBottomNav) b,
        ];
        final selectedIndex = branches.indexWhere(
          (b) => b.index == shell.currentIndex,
        );
        return Stack(
          children: [
            Positioned.fill(child: shell),
            Positioned(
              left: CasacrewSpacing.kCasacrewSpacingM,
              right: CasacrewSpacing.kCasacrewSpacingM,
              bottom: CasacrewSpacing.kCasacrewSpacingM,
              child: SafeArea(
                top: false,
                child: CrewBottomNav(
                  items: [
                    for (final b in branches) b.toNavItem(l10n, compact: true),
                  ],
                  selectedIndex: selectedIndex,
                  isMoreSelected: selectedIndex == -1,
                  onSelected: (position) => _go(branches, position),
                  moreSemanticLabel: l10n.tabMore,
                  onMorePressed: onOpenMore,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

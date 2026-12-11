import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../event/home_shell_event.dart';
import '../uimodel/home_shell_state.dart';
import '../viewmodel/home_shell_viewmodel.dart';
import 'widgets/home_shell_profile_tile.dart';

/// Home shell hosting the persistent bottom navigation (compact) or sidebar
/// (medium/expanded) around the active [NavigationShell] branch.
class HomeShellScreen
    extends BaseScreen<HomeShellViewModel, UiState<HomeShellData>, HomeShellIntent> {
  HomeShellScreen({
    super.key,
    required HomeShellViewModel viewModel,
    required NavigationShell shell,
    required Future<Draft?> Function(BuildContext context) openPlatinotto,
  }) : super(
         viewModel: viewModel,
         safeAreaTop: false,
         safeAreaBottom: false,
         screenPadding: EdgeInsets.zero,
         backgroundBuilder: (_, child) => CrewBackdrop(child: child),
         onEvent: (context, event) =>
             _handleEvent(
               context,
               event,
               viewModel,
               shell,
               openPlatinotto,
             ),
         compactBuilder: (context, state, vm, _) => _HomeShellContent(
           shell: shell,
           data: state.data ?? const HomeShellData(),
           onOpenMore: () => vm.dispatch(const OpenMoreMenuRequested()),
           onProfile: () => vm.dispatch(const ProfilePressed()),
           onMoreDestination: (d) =>
               vm.dispatch(MoreMenuDestinationSelected(d)),
           onLogout: () => vm.dispatch(const LogoutRequested()),
           onPlatinotto: () => vm.dispatch(const PlatinottoRequested()),
         ),
       );

  static void _handleEvent(
    BuildContext context,
    UiEvent event,
    HomeShellViewModel viewModel,
    NavigationShell shell,
    Future<Draft?> Function(BuildContext context) openPlatinotto,
  ) {
    if (event is! HomeShellEffect) return;
    switch (event) {
      case ShowPlatinottoEffect():
        // Platinotto è un modulo a parte: lo apre la app (HomeCoordinator).
        openPlatinotto(context).then((draft) {
          if (draft != null) viewModel.dispatch(PlatinottoDraftOpened(draft));
        });
      case ShowMoreMenuEffect():
        _showMoreMenuSheet(
          context,
          data: viewModel.state.data ?? const HomeShellData(),
          // Con la barra in basso Post e Bozze non hanno posto: stanno qui nel menu.
          showCompactTabs:
              MediaQuery.sizeOf(context).width < CrewBreakpoints.compactMax,
          isPostSelected: shell.currentIndex == HomeBranch.post.index,
          onPost: () => shell.goBranch(
            HomeBranch.post.index,
            initialLocation: shell.currentIndex == HomeBranch.post.index,
          ),
          isDraftsSelected: shell.currentIndex == HomeBranch.drafts.index,
          onDrafts: () => shell.goBranch(
            HomeBranch.drafts.index,
            initialLocation: shell.currentIndex == HomeBranch.drafts.index,
          ),
          onProfile: () => viewModel.dispatch(const ProfilePressed()),
          onSelected: (destination) =>
              viewModel.dispatch(MoreMenuDestinationSelected(destination)),
          onLogout: () => viewModel.dispatch(const LogoutRequested()),
        );
    }
  }

  static void _showMoreMenuSheet(
    BuildContext context, {
    required HomeShellData data,
    required bool showCompactTabs,
    required bool isPostSelected,
    required VoidCallback onPost,
    required bool isDraftsSelected,
    required VoidCallback onDrafts,
    required VoidCallback onProfile,
    required void Function(HomeMoreDestination destination) onSelected,
    required VoidCallback onLogout,
  }) {
    final l10n = HomeLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: CrewMoreMenu(
            header: HomeShellProfileTile(
              data: data,
              onTap: () {
                Navigator.of(sheetContext).pop();
                onProfile();
              },
            ),
            selectedIndex: showCompactTabs
                ? (isPostSelected ? 0 : (isDraftsSelected ? 1 : null))
                : null,
            items: [
              if (showCompactTabs) ...[
                CrewNavItem(
                  label: l10n.tabPost,
                  icon: Icons.edit_note_outlined,
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    onPost();
                  },
                ),
                CrewNavItem(
                  label: l10n.tabBozze,
                  icon: Icons.description_outlined,
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    onDrafts();
                  },
                ),
              ],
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
              label: l10n.moreDebug,
              icon: Icons.bug_report_outlined,
              onTap: () {
                Navigator.of(sheetContext).pop();
                onSelected(HomeMoreDestination.debug);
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
      ),
    );
  }
}

class _HomeShellContent extends StatelessWidget {
  final NavigationShell shell;
  final HomeShellData data;
  final VoidCallback onOpenMore;
  final VoidCallback onProfile;
  final void Function(HomeMoreDestination destination) onMoreDestination;
  final VoidCallback onLogout;
  final VoidCallback onPlatinotto;

  const _HomeShellContent({
    required this.shell,
    required this.data,
    required this.onOpenMore,
    required this.onProfile,
    required this.onMoreDestination,
    required this.onLogout,
    required this.onPlatinotto,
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
                  child: CrewSidebar(
                    items: [for (final b in branches) b.toNavItem(l10n)],
                    selectedIndex: shell.currentIndex,
                    onSelected: (position) => _go(branches, position),
                    secondaryItems: [
                      CrewNavItem(
                        label: l10n.moreAgenda,
                        icon: Icons.calendar_today_outlined,
                        onTap: () =>
                            onMoreDestination(HomeMoreDestination.agenda),
                      ),
                      CrewNavItem(
                        label: l10n.moreMaterials,
                        icon: Icons.folder_outlined,
                        onTap: () =>
                            onMoreDestination(HomeMoreDestination.materials),
                      ),
                      CrewNavItem(
                        label: l10n.moreGallery,
                        icon: Icons.photo_library_outlined,
                        onTap: () =>
                            onMoreDestination(HomeMoreDestination.gallery),
                      ),
                      CrewNavItem(
                        label: l10n.moreAdmin,
                        icon: Icons.tune_rounded,
                        onTap: () =>
                            onMoreDestination(HomeMoreDestination.admin),
                      ),
                      CrewNavItem(
                        label: l10n.moreDebug,
                        icon: Icons.bug_report_outlined,
                        onTap: () =>
                            onMoreDestination(HomeMoreDestination.debug),
                      ),
                      CrewNavItem(
                        label: l10n.moreLogout,
                        icon: Icons.logout_rounded,
                        onTap: onLogout,
                      ),
                    ],
                    footer: HomeShellProfileTile(
                      data: data,
                      onTap: onProfile,
                    ),
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(child: shell),
                      Positioned(
                        right: CasacrewSpacing.kCasacrewSpacingM,
                        bottom: CasacrewSpacing.kCasacrewSpacingM,
                        child: _launcher(l10n),
                      ),
                    ],
                  ),
                ),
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
            Positioned.fill(
              child: CrewHeaderProfileScope(
                profileAction: CrewProfileButton(
                  initials: data.profileInitials,
                  label: data.profileName,
                  onTap: onProfile,
                ),
                child: shell,
              ),
            ),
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
                  centerSemanticLabel: l10n.platinottoTitle,
                  onCenterPressed: onPlatinotto,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _launcher(HomeLocalizations l10n) => CrewAssistantLauncher(
    label: l10n.platinottoTitle,
    onPressed: onPlatinotto,
  );
}

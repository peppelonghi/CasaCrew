import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../event/home_shell_event.dart';
import '../uimodel/home_shell_state.dart';
import '../viewmodel/home_shell_viewmodel.dart';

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
         onEvent: (context, event) => _handleEvent(context, event, viewModel),
         compactBuilder: (context, state, vm, _) => _HomeShellContent(
           shell: shell,
           onOpenMore: () => vm.dispatch(const OpenMoreMenuRequested()),
         ),
       );

  static void _handleEvent(
    BuildContext context,
    UiEvent event,
    HomeShellViewModel viewModel,
  ) {
    if (event is! HomeShellEffect) return;
    switch (event) {
      case ShowMoreMenuEffect():
        _showMoreMenuSheet(
          context,
          onSelected: (destination) =>
              viewModel.dispatch(MoreMenuDestinationSelected(destination)),
          onLogout: () => viewModel.dispatch(const LogoutRequested()),
        );
    }
  }

  static void _showMoreMenuSheet(
    BuildContext context, {
    required void Function(HomeMoreDestination destination) onSelected,
    required VoidCallback onLogout,
  }) {
    final l10n = HomeLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
        child: CrewMoreMenu(
          items: [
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

  List<CrewNavItem> _navItems(HomeLocalizations l10n) => [
    CrewNavItem(label: l10n.tabRecenti, icon: Icons.home_outlined),
    CrewNavItem(label: l10n.tabTeam, icon: Icons.group_outlined),
    CrewNavItem(label: l10n.tabStudio, icon: Icons.photo_outlined),
    CrewNavItem(label: l10n.tabBozze, icon: Icons.description_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final items = _navItems(l10n);

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= CrewBreakpoints.compactMax) {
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
                      items: items,
                      selectedIndex: shell.currentIndex,
                      onSelected: (index) => shell.goBranch(
                        index,
                        initialLocation: index == shell.currentIndex,
                      ),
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
                  items: items,
                  selectedIndex: shell.currentIndex,
                  onSelected: (index) => shell.goBranch(
                    index,
                    initialLocation: index == shell.currentIndex,
                  ),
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

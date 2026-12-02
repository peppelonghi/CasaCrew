import 'package:flutter/material.dart';
import '../atomic/crew_text.dart';
import '../particles/crew_glass.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_icon_size.dart';
import '../tokens/casacrew_radius.dart';
import '../tokens/crew_breakpoints.dart';

/// Navigation destination descriptor for [CrewBottomNav], [CrewSidebar], and [CrewMoreMenu].
class CrewNavItem {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  const CrewNavItem({
    required this.label,
    required this.icon,
    this.onTap,
  });
}

/// Compact floating glass bottom navigation capsule + separate "Altro" button (< 600 dp).
class CrewBottomNav extends StatelessWidget {
  final List<CrewNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback? onMorePressed;
  final String moreSemanticLabel;
  final bool isMoreSelected;

  const CrewBottomNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.onMorePressed,
    this.moreSemanticLabel = 'Altro',
    this.isMoreSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return Row(
      children: [
        Expanded(
          child: CrewGlass(
            borderRadius: CasacrewRadius.brPill,
            height: 68,
            padding: const EdgeInsets.all(5),
            child: Row(
              children: [
                for (var i = 0; i < items.length; i++)
                  Expanded(
                    child: _BottomNavButton(
                      item: items[i],
                      isSelected: i == selectedIndex,
                      onTap: () => onSelected(i),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (onMorePressed != null) ...[
          const SizedBox(width: 10),
          Semantics(
            selected: isMoreSelected,
            button: true,
            label: moreSemanticLabel,
            child: Material(
              color: Colors.transparent,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: onMorePressed,
                customBorder: const CircleBorder(),
                child: CrewGlass(
                  width: 68,
                  height: 68,
                  borderRadius: CasacrewRadius.brPill,
                  padding: const EdgeInsets.all(5),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isMoreSelected
                          ? Theme.of(context).colorScheme.secondaryContainer
                          : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        Icons.more_horiz_rounded,
                        size: CasacrewIconSize.l,
                        color: isMoreSelected ? crew.link : crew.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _BottomNavButton extends StatelessWidget {
  final CrewNavItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _BottomNavButton({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final color = isSelected ? crew.link : crew.textSecondary;

    return Semantics(
      selected: isSelected,
      button: true,
      label: item.label,
      child: Material(
        color: Colors.transparent,
        borderRadius: CasacrewRadius.brPill,
        child: InkWell(
          onTap: onTap,
          borderRadius: CasacrewRadius.brPill,
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              color: isSelected
                  ? scheme.secondaryContainer
                  : Colors.transparent,
              borderRadius: CasacrewRadius.brPill,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 22, color: color),
                const SizedBox(height: 3),
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CrewText.styleFor(
                    CrewTextRole.labelSmall,
                    context: context,
                    color: color,
                  ).copyWith(
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Floating glass sidebar (width 232) for medium/expanded layouts (>= 600 dp).
class CrewSidebar extends StatelessWidget {
  final String brandTitle;
  final List<CrewNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final String? moreLabel;
  final VoidCallback? onMorePressed;

  const CrewSidebar({
    super.key,
    this.brandTitle = 'Casa Crew',
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.moreLabel,
    this.onMorePressed,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return CrewGlass(
      width: CrewBreakpoints.sidebarWidth,
      borderRadius: CasacrewRadius.brDialog,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 18),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
              child: CrewText.titleLarge(brandTitle),
            ),
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const SizedBox(height: 3),
              _SidebarItem(
                item: items[i],
                isSelected: i == selectedIndex,
                onTap: () => onSelected(i),
              ),
            ],
            if (onMorePressed != null) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                child: Divider(height: 1, color: crew.glassPanelBorder),
              ),
              _SidebarItem(
                item: CrewNavItem(
                  label: moreLabel ?? 'Altro',
                  icon: Icons.more_horiz_rounded,
                ),
                isSelected: false,
                onTap: onMorePressed!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final CrewNavItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final color = isSelected ? crew.link : crew.textSecondary;

    return Semantics(
      selected: isSelected,
      button: true,
      label: item.label,
      child: Material(
        color: Colors.transparent,
        borderRadius: CasacrewRadius.brPill,
        child: InkWell(
          onTap: onTap,
          borderRadius: CasacrewRadius.brPill,
          child: Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: isSelected
                  ? scheme.secondaryContainer
                  : Colors.transparent,
              borderRadius: CasacrewRadius.brPill,
              border: Border.all(
                color: isSelected ? crew.glassPanelBorder : Colors.transparent,
                width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
              ),
            ),
            child: Row(
              children: [
                Icon(item.icon, size: CasacrewIconSize.m, color: color),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CrewText.styleFor(
                      CrewTextRole.bodyMedium,
                      context: context,
                      color: color,
                    ).copyWith(
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Overlay popover menu for secondary navigation items anchored to "Altro".
class CrewMoreMenu extends StatelessWidget {
  final List<CrewNavItem> items;
  final int? selectedIndex;

  const CrewMoreMenu({
    super.key,
    required this.items,
    this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return CrewGlass(
      level: CrewGlassLevel.overlay,
      borderRadius: CasacrewRadius.brDialog,
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 1,
                color: scheme.outlineVariant,
              ),
            Material(
              color: Colors.transparent,
              borderRadius: CasacrewRadius.brField,
              child: InkWell(
                onTap: items[i].onTap,
                borderRadius: CasacrewRadius.brField,
                child: Container(
                  decoration: BoxDecoration(
                    color: i == selectedIndex
                        ? scheme.secondaryContainer
                        : Colors.transparent,
                    borderRadius: CasacrewRadius.brField,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        items[i].icon,
                        size: 22,
                        color: i == selectedIndex ? crew.link : scheme.onSurface,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CrewText.titleMedium(
                          items[i].label,
                          color:
                              i == selectedIndex ? crew.link : scheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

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
  final VoidCallback? onCenterPressed;
  final IconData centerIcon;
  final String centerSemanticLabel;

  const CrewBottomNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.onMorePressed,
    this.moreSemanticLabel = 'Altro',
    this.isMoreSelected = false,
    this.onCenterPressed,
    this.centerIcon = Icons.auto_awesome_rounded,
    this.centerSemanticLabel = 'Platinotto',
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    if (onCenterPressed != null) {
      final totalSlots = items.length + (onMorePressed != null ? 1 : 0);
      final centerSlotIndex = totalSlots ~/ 2;
      final children = <Widget>[];
      var itemCursor = 0;

      for (var slot = 0; slot < totalSlots + 1; slot++) {
        if (slot == centerSlotIndex) {
          children.add(
            Expanded(
              child: _CenterNavAction(
                icon: centerIcon,
                label: centerSemanticLabel,
                onTap: onCenterPressed!,
              ),
            ),
          );
        } else if (itemCursor < items.length) {
          final index = itemCursor++;
          children.add(
            Expanded(
              child: _BottomNavButton(
                item: items[index],
                isSelected: index == selectedIndex,
                onTap: () => onSelected(index),
              ),
            ),
          );
        } else if (onMorePressed != null) {
          children.add(
            Expanded(
              child: _BottomNavButton(
                item: CrewNavItem(
                  label: moreSemanticLabel,
                  icon: Icons.grid_view_rounded,
                ),
                isSelected: isMoreSelected,
                onTap: onMorePressed!,
              ),
            ),
          );
        }
      }

      return CrewGlass(
        borderRadius: CasacrewRadius.brPill,
        height: 68,
        padding: const EdgeInsets.all(5),
        child: Row(children: children),
      );
    }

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

class _CenterNavAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _CenterNavAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: Colors.transparent,
        borderRadius: CasacrewRadius.brPill,
        child: InkWell(
          onTap: onTap,
          borderRadius: CasacrewRadius.brPill,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 36,
                height: 36,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: crew.link.withValues(alpha: 0.22),
                  shape: BoxShape.circle,
                  border: Border.all(color: crew.link, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: crew.link.withValues(alpha: 0.4),
                      blurRadius: 12,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Image.asset(
                  'assets/branding/casacrew_logo.png',
                  package: 'casacrew_design_system',
                  fit: BoxFit.contain,
                  excludeFromSemantics: true,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CrewText.styleFor(
                  CrewTextRole.labelSmall,
                  context: context,
                  color: crew.textSecondary,
                ).copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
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
  final Widget? header;
  final List<CrewNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final List<CrewNavItem> secondaryItems;
  final String? moreLabel;
  final VoidCallback? onMorePressed;
  final Widget? footer;

  const CrewSidebar({
    super.key,
    this.brandTitle = 'Casa Crew',
    this.header,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.secondaryItems = const [],
    this.moreLabel,
    this.onMorePressed,
    this.footer,
  });

  Widget _buildNavList(CrewColors crew) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 0; i < items.length; i++) ...[
        if (i > 0) const SizedBox(height: 3),
        _SidebarItem(
          item: items[i],
          isSelected: i == selectedIndex,
          onTap: () => onSelected(i),
        ),
      ],
      if (secondaryItems.isNotEmpty) ...[
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
          child: Divider(height: 1, color: crew.glassPanelBorder),
        ),
        for (var i = 0; i < secondaryItems.length; i++) ...[
          if (i > 0) const SizedBox(height: 3),
          _SidebarItem(
            item: secondaryItems[i],
            isSelected: false,
            onTap: secondaryItems[i].onTap ?? () {},
          ),
        ],
      ] else if (onMorePressed != null) ...[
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
  );

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return CrewGlass(
      width: CrewBreakpoints.sidebarWidth,
      borderRadius: CasacrewRadius.brDialog,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: footer != null ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: CrewText.titleLarge(brandTitle),
          ),
          if (header != null) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 0, 6, 12),
              child: header!,
            ),
          ],
          if (footer != null)
            Expanded(
              child: SingleChildScrollView(child: _buildNavList(crew)),
            )
          else
            Flexible(
              child: SingleChildScrollView(child: _buildNavList(crew)),
            ),
          if (footer != null) ...[
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: footer!,
            ),
          ],
        ],
      ),
    );
  }
}

/// Blocco profilo per header o footer della [CrewSidebar].
class CrewSidebarProfileTile extends StatelessWidget {
  final String initials;
  final String name;
  final String? subtitle;
  final String? eyebrow;
  final VoidCallback? onTap;
  final bool isLoading;

  const CrewSidebarProfileTile({
    super.key,
    required this.initials,
    required this.name,
    this.subtitle,
    this.eyebrow,
    this.onTap,
    this.isLoading = false,
  });

  const CrewSidebarProfileTile.loading({super.key})
    : initials = '',
      name = '',
      subtitle = null,
      eyebrow = null,
      onTap = null,
      isLoading = true;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    if (isLoading) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: crew.fieldFill,
                shape: BoxShape.circle,
                border: Border.all(
                  color: crew.glassPanelBorder,
                  width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
                ),
              ),
              alignment: Alignment.center,
              child: const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 12,
                    width: 110,
                    decoration: BoxDecoration(
                      color: crew.fieldFill,
                      borderRadius: CasacrewRadius.brPill,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    height: 10,
                    width: 80,
                    decoration: BoxDecoration(
                      color: crew.fieldFill,
                      borderRadius: CasacrewRadius.brPill,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (eyebrow != null && eyebrow!.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: crew.warning.fg,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: CrewText.labelSmall(
                    eyebrow!,
                    color: crew.warning.fg,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
            child: Divider(height: 1, color: crew.glassPanelBorder),
          ),
        ],
        Material(
          color: Colors.transparent,
          borderRadius: CasacrewRadius.brField,
          child: InkWell(
            onTap: onTap,
            borderRadius: CasacrewRadius.brField,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: crew.fieldFill,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: crew.glassPanelBorder,
                        width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: CrewText.titleSmall(
                      initials,
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CrewText.titleSmall(
                          name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (subtitle != null && subtitle!.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          CrewText.bodySmall(
                            subtitle!,
                            color: crew.textSecondary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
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
  final Widget? header;
  final List<CrewNavItem> items;
  final int? selectedIndex;

  const CrewMoreMenu({
    super.key,
    this.header,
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
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
        children: [
          if (header != null) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 6, 6, 8),
              child: header!,
            ),
            Divider(
              height: 1,
              thickness: 1,
              color: scheme.outlineVariant,
            ),
          ],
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
      ),
    );
  }
}

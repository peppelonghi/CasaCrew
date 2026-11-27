import 'package:flutter/material.dart';

class CasacrewBottomBarItem {
  final IconData icon;
  final IconData? activeIcon;
  final String label;
  final VoidCallback onTap;

  const CasacrewBottomBarItem({
    required this.icon,
    this.activeIcon,
    required this.label,
    required this.onTap,
  });
}

class CasacrewBottomBar extends StatelessWidget {
  final int currentIndex;
  final List<CasacrewBottomBarItem> items;

  const CasacrewBottomBar({
    super.key,
    required this.currentIndex,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.12),
            width: 0.5,
          ),
        ),
      ),
      child: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (index) => items[index].onTap(),
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurface.withValues(alpha: 0.38),
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 11,
          letterSpacing: 0.3,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 11, letterSpacing: 0.3),
        items: items
            .map(
              (item) => BottomNavigationBarItem(
                icon: Icon(item.icon),
                activeIcon: Icon(item.activeIcon ?? item.icon),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

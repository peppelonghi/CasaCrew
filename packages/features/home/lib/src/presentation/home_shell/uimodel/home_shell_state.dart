import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

/// Rami dello shell, nell'ordine dei nodi di `HomeRoutingModule`.
enum HomeBranch {
  recent(icon: Icons.home_outlined),
  team(icon: Icons.group_outlined),
  studio(icon: Icons.photo_outlined),
  post(icon: Icons.edit_note_outlined, inBottomNav: false),
  drafts(icon: Icons.description_outlined, inBottomNav: false);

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

class HomeShellData {
  const HomeShellData({
    this.profile,
    this.isProfileLoading = true,
  });

  final Profile? profile;
  final bool isProfileLoading;

  String get profileName => profile?.displayName ?? '';

  String get profileInitials => profile?.initials ?? '';

  String? organizationEyebrow(HomeLocalizations l10n) {
    final orgName = profile?.organizationName?.trim() ?? '';
    if (orgName.isEmpty) return l10n.sidebarPrivateSpace;
    return '${orgName.toUpperCase()} · ${l10n.sidebarPrivateSpace}';
  }

  String profileSubtitle(HomeLocalizations l10n) {
    final role = profile?.roleTitle?.trim() ?? '';
    if (role.isNotEmpty) return role;
    return l10n.sidebarPersonalSpaceSubtitle;
  }

  HomeShellData copyWith({
    Profile? profile,
    bool? isProfileLoading,
  }) => HomeShellData(
    profile: profile ?? this.profile,
    isProfileLoading: isProfileLoading ?? this.isProfileLoading,
  );
}

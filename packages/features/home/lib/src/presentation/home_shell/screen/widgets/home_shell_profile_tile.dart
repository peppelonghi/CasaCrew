import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../uimodel/home_shell_state.dart';

/// Widget del profilo mostrato nella sidebar e nell'header del menu "Altro".
class HomeShellProfileTile extends StatelessWidget {
  const HomeShellProfileTile({
    super.key,
    required this.data,
    this.onTap,
  });

  final HomeShellData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    if (data.profileName.isNotEmpty) {
      final l10n = HomeLocalizations.of(context)!;
      return CrewSidebarProfileTile(
        eyebrow: data.organizationEyebrow(l10n),
        initials: data.profileInitials,
        name: data.profileName,
        subtitle: data.profileSubtitle(l10n),
        onTap: onTap,
      );
    }
    if (data.isProfileLoading) {
      return const CrewSidebarProfileTile.loading();
    }
    return const SizedBox.shrink();
  }
}

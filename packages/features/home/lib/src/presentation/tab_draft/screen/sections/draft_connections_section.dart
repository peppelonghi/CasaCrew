import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../uimodel/draft_ui_models.dart';

/// Card degli account social: nessuno collegato, uno solo o entrambi.
class DraftConnectionsSection extends StatelessWidget {
  const DraftConnectionsSection({
    super.key,
    required this.accounts,
    this.onConnectInstagram,
    this.onConnectFacebook,
    this.onDisconnectInstagram,
    this.onDisconnectFacebook,
  });

  final DraftAccountsUiModel accounts;
  final VoidCallback? onConnectInstagram;
  final VoidCallback? onConnectFacebook;
  final VoidCallback? onDisconnectInstagram;
  final VoidCallback? onDisconnectFacebook;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;

    return CrewGlass(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: accounts.noneConnected
            ? _disconnected(l10n)
            : _connected(l10n),
      ),
    );
  }

  List<Widget> _disconnected(HomeLocalizations l10n) => [
    CrewText.titleLarge(l10n.bozzeConnectTitle),
    const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
    CrewText.bodyMedium(l10n.bozzeConnectBody),
    const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
    CrewButton(
      label: l10n.bozzeInstagramNotConnected,
      style: CrewButtonStyle.secondary,
      expand: true,
      onPressed: null,
    ),
    const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
    CrewButton(
      label: l10n.bozzeFacebookNotConnected,
      style: CrewButtonStyle.secondary,
      expand: true,
      onPressed: null,
    ),
    const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
    CrewText.bodySmall(l10n.bozzeConnectHint),
  ];

  List<Widget> _connected(HomeLocalizations l10n) => [
    CrewText.titleLarge(l10n.bozzeAccountsTitle),
    const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
    _row(
      l10n,
      initials: 'IG',
      name: l10n.studioSocialInstagram,
      account: accounts.instagram,
      requirement: l10n.bozzeInstagramRequirement,
      onConnect: onConnectInstagram,
      onDisconnect: onDisconnectInstagram,
    ),
    const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
    _row(
      l10n,
      initials: 'FB',
      name: l10n.studioSocialFacebook,
      account: accounts.facebook,
      requirement: l10n.bozzeFacebookRequirement,
      onConnect: onConnectFacebook,
      onDisconnect: onDisconnectFacebook,
    ),
    const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
    CrewText.bodySmall(l10n.bozzeAccountsHint),
  ];

  Widget _row(
    HomeLocalizations l10n, {
    required String initials,
    required String name,
    required String? account,
    required String requirement,
    required VoidCallback? onConnect,
    required VoidCallback? onDisconnect,
  }) {
    final connected = account != null;
    return CrewConnectionRow(
      initials: initials,
      name: name,
      detail: account ?? requirement,
      connected: connected,
      statusLabel: connected ? l10n.bozzeConnected : l10n.bozzeNotConnected,
      actionLabel: connected ? l10n.bozzeDisconnect : l10n.bozzeConnect,
      onAction: connected ? onDisconnect : onConnect,
    );
  }
}

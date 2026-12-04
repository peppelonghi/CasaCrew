import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/team_event.dart';
import '../../uimodel/team_state.dart';
import 'team_labels.dart';
import 'team_member_card.dart';

/// Contenuto del tab: intestazione, poi caricamento, errore o card a seconda
/// di [TeamData.status]. Trasforma i tap in intent per il ViewModel.
class TeamContent extends StatelessWidget {
  const TeamContent({
    super.key,
    required this.data,
    required this.onIntent,
    this.wide = false,
  });

  final TeamData data;
  final ValueChanged<TeamIntent> onIntent;

  /// Card affiancate (tablet e web) invece che in colonna.
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        CasacrewSpacing.kCasacrewSpacingM,
        CasacrewSpacing.kCasacrewSpacingL,
        CasacrewSpacing.kCasacrewSpacingM,
        // Spazio per la barra di navigazione dello shell.
        CasacrewSpacing.kCasacrewSpacingXXL * 2,
      ),
      children: [
        CrewHomeHeader(
          eyebrow: l10n.teamEyebrow,
          title: l10n.teamHeading,
          subtitle: l10n.teamSubtitle,
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
        switch (data.status) {
          TeamStatus.loading => CrewStateView(
            kind: CrewStateKind.loading,
            message: l10n.teamLoading,
          ),
          TeamStatus.error => CrewStateView(
            kind: CrewStateKind.error,
            message: l10n.teamLoadError,
            retryLabel: l10n.teamRetry,
            onRetry: () => onIntent(const TeamRetryRequested()),
          ),
          TeamStatus.list => _Cards(cards: data.cards, wide: wide, onIntent: onIntent, l10n: l10n),
        },
      ],
    );
  }
}

class _Cards extends StatelessWidget {
  const _Cards({
    required this.cards,
    required this.wide,
    required this.onIntent,
    required this.l10n,
  });

  final List<TeamCardUiModel> cards;
  final bool wide;
  final ValueChanged<TeamIntent> onIntent;
  final HomeLocalizations l10n;

  Widget _card(TeamCardUiModel card) => TeamMemberCard(
    initials: teamInitials(card.member.name),
    name: card.member.name,
    subtitle: l10n.teamMemberSubtitle(
      l10n.teamRole(card.member.role),
      l10n.teamCharacter(card.member.character),
    ),
    editLabel: l10n.teamEditMember(card.member.name),
    tasks: [for (final kind in card.tasks) l10n.teamTask(kind)],
    onEdit: () => onIntent(TeamMemberEditRequested(card.member.role)),
    onTask: (i) => onIntent(TeamTaskSelected(card.member.role, card.tasks[i])),
  );

  @override
  Widget build(BuildContext context) {
    if (!wide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < cards.length; i++) ...[
            if (i > 0) const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            _card(cards[i]),
          ],
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < cards.length; i++) ...[
          if (i > 0) const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
          Expanded(child: _card(cards[i])),
        ],
      ],
    );
  }
}

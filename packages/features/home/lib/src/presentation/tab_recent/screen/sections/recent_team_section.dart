import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';
import '../../uimodel/recent_ui_models.dart';
import '../../../tab_team/screen/widgets/team_labels.dart';

/// "La tua squadra": quick entry points to the AI team agents driven by
/// [RecentTeamUiModel].
class RecentTeamSection extends StatelessWidget {
  const RecentTeamSection({
    super.key,
    required this.team,
    required this.onIntent,
    this.isWide = false,
  });

  final RecentTeamState team;
  final void Function(RecentIntent intent) onIntent;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final ui = team.teamUi;
    if (ui is RecentTeamEmptyUiModel) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: CasacrewSpacing.kCasacrewSpacingXL,
            bottom: CasacrewSpacing.kCasacrewSpacingM,
          ),
          child: Row(
            children: [
              Expanded(child: CrewText.titleLarge(l10n.recentTeamSection)),
              CrewButton(
                label: l10n.recentTeamManage,
                style: CrewButtonStyle.text,
                onPressed: () => onIntent(const RecentManageTeamRequested()),
              ),
            ],
          ),
        ),
        switch (ui) {
          RecentTeamEmptyUiModel() => const SizedBox.shrink(),
          RecentTeamStateUiModel(
            :final kind,
            :final message,
            :final retryLabel,
          ) =>
            CrewStateView(
              kind: kind,
              message: message.asText(context),
              retryLabel: retryLabel?.asText(context),
              onRetry: retryLabel == null
                  ? null
                  : () => onIntent(const RecentTeamRetryRequested()),
            ),
          RecentTeamLoadedUiModel(:final agents) => _AgentGrid(
            agents: agents,
            isWide: isWide,
            onTap: (id) => onIntent(RecentAgentSelected(id)),
          ),
        },
      ],
    );
  }
}

class _AgentGrid extends StatelessWidget {
  const _AgentGrid({
    required this.agents,
    required this.isWide,
    required this.onTap,
  });

  final List<RecentAgentItem> agents;
  final bool isWide;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    if (!isWide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < agents.length; i++) ...[
            if (i > 0)
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingSM),
            _AgentCard(agent: agents[i], onTap: () => onTap(agents[i].id)),
          ],
        ],
      );
    }
    return Row(
      children: [
        for (var i = 0; i < agents.length; i++) ...[
          if (i > 0) const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
          Expanded(
            child: _AgentCard(
              agent: agents[i],
              onTap: () => onTap(agents[i].id),
            ),
          ),
        ],
      ],
    );
  }
}

class _AgentCard extends StatelessWidget {
  const _AgentCard({required this.agent, required this.onTap});

  final RecentAgentItem agent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      child: CrewListRow(
        leading: CrewAvatar(initials: agent.initial),
        title: agent.name,
        subtitle: l10n.teamRole(agent.role),
        onTap: onTap,
      ),
    );
  }
}

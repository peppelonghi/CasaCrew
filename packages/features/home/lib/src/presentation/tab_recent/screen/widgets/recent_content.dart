import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';
import '../../uimodel/recent_ui_models.dart';
import '../sections/recent_featured_section.dart';
import '../sections/recent_header_section.dart';
import '../sections/recent_other_works_section.dart';

typedef RecentLayoutBuilder = Widget Function(
  Widget header,
  Widget sectionHeader,
  Widget featured,
  Widget? otherWorks,
);

/// Shared viewport and section composition for both responsive layouts.
class RecentContent extends StatelessWidget {
  const RecentContent({
    super.key,
    required this.data,
    required this.onIntent,
    required this.bottomInset,
    required this.layoutBuilder,
    this.isWide = false,
  });

  final RecentData data;
  final void Function(RecentIntent intent) onIntent;
  final double bottomInset;
  final RecentLayoutBuilder layoutBuilder;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final hasDrafts = data.featured != null;
    final otherWorks = data.others.isEmpty
        ? null
        : RecentOtherWorksSection(works: data.othersUi, onIntent: onIntent);
    void openNewWork() => _showNewWorkChooser(context, onIntent);

    final sectionHeader = Padding(
      padding: const EdgeInsets.only(
        top: CasacrewSpacing.kCasacrewSpacingXL,
        bottom: CasacrewSpacing.kCasacrewSpacingM,
      ),
      child: Row(
        children: [
          Expanded(child: CrewText.titleLarge(l10n.recentWorkSection)),
          if (hasDrafts)
            CrewButton(
              label: l10n.recentShowAll,
              icon: Icons.arrow_forward_rounded,
              style: CrewButtonStyle.text,
              onPressed: () => onIntent(const RecentShowAllDraftsRequested()),
            ),
        ],
      ),
    );

    return RefreshIndicator(
      onRefresh: () async => onIntent(const RecentRefreshRequested()),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          bottomInset,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 970),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                layoutBuilder(
                  RecentHeaderSection(onNewWork: openNewWork, isWide: isWide),
                  sectionHeader,
                  RecentFeaturedSection(
                    data: data,
                    onIntent: onIntent,
                    onNewWork: openNewWork,
                  ),
                  otherWorks,
                ),
                if (hasDrafts) ...[
                  const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
                  CrewGlass(
                    borderRadius: CasacrewRadius.brPanel,
                    padding: const EdgeInsets.all(
                      CasacrewSpacing.kCasacrewSpacingM,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.description_outlined,
                          size: CasacrewIconSize.m,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
                        Expanded(child: CrewText.bodySmall(l10n.recentOfflineNote)),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _showNewWorkChooser(
  BuildContext context,
  void Function(RecentIntent intent) onIntent,
) {
  Widget content(BuildContext ctx) => _NewWorkChooser(
    onPick: (kind) {
      Navigator.of(ctx).pop();
      onIntent(RecentNewWorkRequested(kind: kind));
    },
  );
  if (MediaQuery.sizeOf(context).width < CrewBreakpoints.compactMax) {
    return showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      backgroundColor: CrewPalette.transparent,
      builder: content,
    );
  }
  return showDialog<void>(
    context: context,
    builder: (ctx) => Dialog(
      backgroundColor: CrewPalette.transparent,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: CrewBreakpoints.dialogWidth,
        ),
        child: content(ctx),
      ),
    ),
  );
}

class _NewWorkChooser extends StatelessWidget {
  const _NewWorkChooser({required this.onPick});

  final ValueChanged<DraftKind> onPick;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CrewText.titleMedium(l10n.recentNewWorkModalTitle),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                      CrewText.bodySmall(l10n.recentNewWorkModalSubtitle),
                    ],
                  ),
                ),
                CrewIconButton(
                  icon: Icons.close,
                  semanticLabel: MaterialLocalizations.of(
                    context,
                  ).closeButtonTooltip,
                  size: 36,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewListRow(
              leading: const Icon(Icons.photo_outlined),
              title: l10n.recentNewWorkProperty,
              onTap: () => onPick(DraftKind.property),
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewListRow(
              leading: const Icon(Icons.edit_note_outlined),
              title: l10n.recentNewWorkTopic,
              onTap: () => onPick(DraftKind.topic),
            ),
          ],
        ),
      ),
    );
  }
}

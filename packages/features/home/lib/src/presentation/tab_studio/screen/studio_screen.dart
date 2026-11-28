import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../event/studio_event.dart';
import '../uimodel/studio_state.dart';
import '../viewmodel/studio_viewmodel.dart';
import 'sections/studio_import_section.dart';
import 'sections/studio_preview_section.dart';
import 'sections/studio_property_section.dart';
import 'sections/studio_signature_section.dart';
import 'sections/studio_social_post_sheet.dart';
import 'sections/studio_template_section.dart';

class StudioScreen
    extends BaseScreen<StudioViewModel, UiState<StudioData>, StudioIntent> {
  StudioScreen({
    super.key,
    required StudioViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         screenPadding: EdgeInsets.zero,
         backgroundBuilder: (_, child) => child,
         onEvent: (context, event) => _handleEvent(context, event, viewModel),
         compactBuilder: (_, state, vm, _) =>
             _buildBody(state, vm, isWide: false),
         mediumBuilder: (_, state, vm, _) =>
             _buildBody(state, vm, isWide: false),
         expandedBuilder: (_, state, vm, _) =>
             _buildBody(state, vm, isWide: true),
       );

  static void _handleEvent(
    BuildContext context,
    UiEvent event,
    StudioViewModel viewModel,
  ) {
    if (event is! StudioEffect) return;
    switch (event) {
      case ShowSocialPostComposerEffect(:final initialCaption):
        showStudioSocialPostComposer(
          context,
          data: viewModel.state.data ?? const StudioData(),
          initialCaption: initialCaption,
        );
    }
  }

  static Widget _buildBody(
    UiState<StudioData> state,
    StudioViewModel vm, {
    required bool isWide,
  }) {
    final data = state.data;
    if (data == null) return const SizedBox.shrink();
    return _StudioContent(
      data: data,
      isLoading: state.isLoading,
      onIntent: vm.dispatch,
      isWide: isWide,
    );
  }
}

class _StudioContent extends StatelessWidget {
  const _StudioContent({
    required this.data,
    required this.isLoading,
    required this.onIntent,
    required this.isWide,
  });

  final StudioData data;
  final bool isLoading;
  final void Function(StudioIntent intent) onIntent;
  final bool isWide;

  Widget _buildHeader(HomeLocalizations l10n) => CrewHomeHeader(
    eyebrow: l10n.studioEyebrow,
    title: l10n.studioHeading,
    subtitle: l10n.studioSubtitle,
    statusChip: CrewStatusChip(
      label: l10n.studioDraftOnline,
      tone: CrewStatusTone.success,
    ),
    trailing: const CrewStatusChip(
      label: 'Platinum',
      tone: CrewStatusTone.neutral,
      showDot: false,
    ),
  );

  Widget _buildSegmented(HomeLocalizations l10n) =>
      CrewSegmentedControl<StudioSection>(
        selected: data.selectedSection,
        onChanged: (section) => onIntent(StudioSectionChanged(section)),
        options: [
          CrewOptionItem(
            value: StudioSection.property,
            label: l10n.studioSegProperty,
          ),
          CrewOptionItem(
            value: StudioSection.template,
            label: l10n.studioSegTemplate,
          ),
          CrewOptionItem(
            value: StudioSection.signature,
            label: l10n.studioSegSignature,
          ),
        ],
      );

  Widget _buildSectionBody() => switch (data.selectedSection) {
    StudioSection.property => StudioPropertySection(
      data: data,
      isLoading: isLoading,
      onIntent: onIntent,
    ),
    StudioSection.template => StudioTemplateSection(
      data: data,
      onIntent: onIntent,
    ),
    StudioSection.signature => StudioSignatureSection(
      data: data,
      onIntent: onIntent,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final bottomInset = isWide
        ? CasacrewSpacing.kCasacrewSpacingL
        : CasacrewSpacing.kCasacrewSpacingXXL * 2;
    final padding = EdgeInsets.fromLTRB(
      CasacrewSpacing.kCasacrewSpacingM,
      CasacrewSpacing.kCasacrewSpacingM,
      CasacrewSpacing.kCasacrewSpacingM,
      bottomInset,
    );

    if (isWide) {
      return SingleChildScrollView(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(l10n),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      StudioImportCard(
                        data: data,
                        isLoading: isLoading,
                        onIntent: onIntent,
                      ),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                      StudioSyncCard(
                        syncWithTeam: data.syncWithTeam,
                        onChanged: (v) => onIntent(StudioSyncChanged(v)),
                      ),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                      _buildSegmented(l10n),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                      _buildSectionBody(),
                    ],
                  ),
                ),
                const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                Expanded(
                  flex: 2,
                  child: StudioPreviewSection(data: data, onIntent: onIntent),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(l10n),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          StudioImportCard(
            data: data,
            isLoading: isLoading,
            onIntent: onIntent,
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          StudioSyncCard(
            syncWithTeam: data.syncWithTeam,
            onChanged: (v) => onIntent(StudioSyncChanged(v)),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          _buildSegmented(l10n),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          _buildSectionBody(),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          StudioPreviewSection(data: data, onIntent: onIntent),
        ],
      ),
    );
  }
}

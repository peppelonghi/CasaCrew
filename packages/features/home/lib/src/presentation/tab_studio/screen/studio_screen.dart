import 'dart:async';

import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../studio_shared/replace_work_dialog.dart';
import '../../studio_shared/studio_social_post_sheet.dart';
import '../event/studio_event.dart';
import '../uimodel/studio_enum_l10n.dart';
import '../uimodel/studio_state.dart';
import '../viewmodel/studio_viewmodel.dart';
import 'studio_graphic_spec.dart';
import 'sections/studio_import_section.dart';
import 'sections/studio_preview_section.dart';
import 'sections/studio_property_section.dart';
import 'sections/studio_signature_section.dart';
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
      case ShowSocialPostComposerEffect():
        final l10n = HomeLocalizations.of(context)!;
        final data = viewModel.state.data ?? const StudioData();
        final spec = studioGraphicSpec(data, l10n: l10n);
        showStudioSocialPostComposer(
          context,
          spec: spec,
          initialCaption: data.socialCaption(l10n),
          onSaveDraft: ({
            required caption,
            required channels,
            required placement,
          }) => viewModel.dispatch(
            StudioSaveDraftRequested(
              caption: caption,
              channels: channels,
              placement: placement,
              copy: spec?.copy,
            ),
          ),
        );
      case CopyPostDataToClipboardEffect():
        final l10n = HomeLocalizations.of(context)!;
        final data = viewModel.state.data ?? const StudioData();
        Clipboard.setData(ClipboardData(text: data.socialCaption(l10n)));
      case ConfirmReplaceWorkEffect(:final draft):
        showReplaceWorkDialog(
          context,
          opening: draft != null,
          onConfirm: () => viewModel.dispatch(StudioOpenConfirmed(draft)),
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
    trailing: const CrewStatusChip(
      label: 'Platinum',
      tone: CrewStatusTone.neutral,
      showDot: false,
    ),
  );

  Widget _buildSubjectPart() => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StudioImportCard(
          data: data,
          isLoading: isLoading,
          onIntent: onIntent,
        ),
        // "Usa questo immobile anche negli altri servizi": nascosto finché
        // non c'è il tab Team che lo usa.
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        StudioPropertySection(
          data: data,
          isLoading: isLoading,
          onIntent: onIntent,
        ),
      ],
    );

  Widget _buildSegmented(HomeLocalizations l10n) =>
      CrewSegmentedControl<StudioSection>(
        selected: data.selectedSection,
        onChanged: (section) => onIntent(StudioSectionChanged(section)),
        options: [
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

    final child = isWide
        ? Column(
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
                        _buildSubjectPart(),
                        const SizedBox(
                          height: CasacrewSpacing.kCasacrewSpacingM,
                        ),
                        _buildSegmented(l10n),
                        const SizedBox(
                          height: CasacrewSpacing.kCasacrewSpacingM,
                        ),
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
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(l10n),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              _buildSubjectPart(),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              _buildSegmented(l10n),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              _buildSectionBody(),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              StudioPreviewSection(data: data, onIntent: onIntent),
            ],
          );

    return RefreshIndicator(
      onRefresh: () {
        final completer = Completer<void>();
        onIntent(StudioRefreshRequested(completer: completer));
        return completer.future;
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: padding,
        child: child,
      ),
    );
  }
}

import 'dart:async';

import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/studio_event.dart';
import '../../uimodel/studio_state.dart';
import '../sections/studio_import_section.dart';
import '../sections/studio_preview_section.dart';
import '../sections/studio_property_section.dart';
import '../sections/studio_signature_section.dart';
import '../sections/studio_template_section.dart';

typedef StudioLayoutBuilder = Widget Function(
  Widget header,
  List<Widget> editor,
  Widget preview,
);

class StudioContent extends StatelessWidget {
  const StudioContent({
    super.key,
    required this.data,
    required this.isLoading,
    required this.onIntent,
    required this.bottomInset,
    required this.layoutBuilder,
  });

  final StudioData data;
  final bool isLoading;
  final void Function(StudioIntent intent) onIntent;
  final double bottomInset;
  final StudioLayoutBuilder layoutBuilder;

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
    const gap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingM);
    final editor = [
      StudioImportCard(
        data: data,
        isLoading: isLoading,
        onIntent: onIntent,
      ),
      // "Usa questo immobile anche negli altri servizi": nascosto finché
      // non c'è il tab Team che lo usa.
      gap,
      StudioPropertySection(
        data: data,
        isLoading: isLoading,
        onIntent: onIntent,
      ),
      gap,
      _buildSegmented(l10n),
      gap,
      _buildSectionBody(),
    ];
    final preview = StudioPreviewSection(data: data, onIntent: onIntent);

    final child = layoutBuilder(_buildHeader(l10n), editor, preview);

    return RefreshIndicator(
      onRefresh: () {
        final completer = Completer<void>();
        onIntent(StudioRefreshRequested(completer: completer));
        return completer.future;
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingM,
          bottomInset,
        ),
        child: child,
      ),
    );
  }
}

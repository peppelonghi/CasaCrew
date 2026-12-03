import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/studio_event.dart';
import '../../uimodel/studio_state.dart';

/// Card "Parti da un annuncio" con import RE/MAX, apri annuncio e demo.
class StudioImportCard extends StatefulWidget {
  const StudioImportCard({
    super.key,
    required this.data,
    required this.isLoading,
    required this.onIntent,
  });

  final StudioData data;
  final bool isLoading;
  final void Function(StudioIntent intent) onIntent;

  @override
  State<StudioImportCard> createState() => _StudioImportCardState();
}

class _StudioImportCardState extends State<StudioImportCard> {
  late final TextEditingController _urlController = TextEditingController(
    text: widget.data.listingUrl,
  );

  @override
  void didUpdateWidget(covariant StudioImportCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_urlController.text != widget.data.listingUrl) {
      _urlController.text = widget.data.listingUrl;
    }
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  String _localizeWarning(HomeLocalizations l10n, String code) => switch (code) {
    'missing_title' => l10n.studioWarnMissingTitle,
    'missing_city' => l10n.studioWarnMissingCity,
    'missing_price' => l10n.studioWarnMissingPrice,
    'missing_sqm' => l10n.studioWarnMissingSqm,
    'missing_cover_image' => l10n.studioWarnMissingCover,
    _ => code,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: CrewText.titleMedium(l10n.studioImportTitle)),
              CrewStatusChip(
                label: l10n.studioImportBadge,
                tone: CrewStatusTone.info,
                showDot: false,
              ),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewTextField(
            label: l10n.studioImportUrlLabel,
            controller: _urlController,
            hintText: l10n.studioImportUrlHint,
            keyboardType: TextInputType.url,
            onChanged: (v) => widget.onIntent(StudioListingUrlChanged(v)),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewButton(
            label: l10n.studioImportAction,
            style: CrewButtonStyle.primary,
            expand: true,
            enabled: widget.data.canImport && !widget.isLoading,
            onPressed: widget.data.canImport
                ? () => widget.onIntent(const StudioImportRequested())
                : null,
          ),
          if (widget.data.canOpenListing) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewButton(
              label: l10n.studioOpenListing,
              icon: Icons.open_in_new_rounded,
              style: CrewButtonStyle.secondary,
              expand: true,
              onPressed: () =>
                  widget.onIntent(const StudioOpenListingRequested()),
            ),
          ],
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          Row(
            children: [
              Expanded(child: CrewText.bodySmall(l10n.studioImportOrManual)),
              CrewButton(
                label: l10n.studioTryDemoCarla,
                style: CrewButtonStyle.text,
                onPressed: () =>
                    widget.onIntent(const StudioDemoDataRequested()),
              ),
            ],
          ),
          if (widget.data.isDemoData) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
            CrewText.bodySmall(l10n.studioDemoNote),
          ],
          if (widget.data.importedAt != null &&
              widget.data.importWarnings.isNotEmpty) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            CrewText.bodySmall(
              widget.data.importWarnings
                  .map((code) => _localizeWarning(l10n, code))
                  .join(' '),
            ),
          ],
        ],
      ),
    );
  }
}

/// Card interruttore per condividere l'immobile con gli altri servizi.
class StudioSyncCard extends StatelessWidget {
  const StudioSyncCard({
    super.key,
    required this.syncWithTeam,
    required this.onChanged,
  });

  final bool syncWithTeam;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(child: CrewText.bodyMedium(l10n.studioSyncTitle)),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              Switch.adaptive(value: syncWithTeam, onChanged: onChanged),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodySmall(l10n.studioSyncHelper),
        ],
      ),
    );
  }
}

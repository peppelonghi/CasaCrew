import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../event/studio_event.dart';
import '../../uimodel/studio_state.dart';
import '../studio_graphic_spec.dart';

/// Colonna anteprima, download e azioni social.
class StudioPreviewSection extends StatefulWidget {
  const StudioPreviewSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final StudioData data;
  final void Function(StudioIntent intent) onIntent;

  @override
  State<StudioPreviewSection> createState() => _StudioPreviewSectionState();
}

class _StudioPreviewSectionState extends State<StudioPreviewSection> {
  GraphicExportFormat _selectedFormat = GraphicExportFormat.png;
  bool _isExporting = false;

  Future<void> _export(HomeLocalizations l10n) async {
    final spec = studioGraphicSpec(widget.data);
    if (spec == null || _isExporting) return;

    final format = _selectedFormat;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _isExporting = true);
    try {
      final exporter = GraphicExporter();
      final bytes = format == GraphicExportFormat.png
          ? await exporter.exportPng(context, spec)
          : await exporter.exportJpg(context, spec);
      final saved = await FilePicker.saveFile(
        fileName: GraphicExporter.fileName(spec, format: format),
        bytes: bytes,
        mimeType: switch (format) {
          GraphicExportFormat.png => 'image/png',
          GraphicExportFormat.jpg => 'image/jpeg',
        },
      );
      if (!mounted || saved == null) return;
      messenger.showSnackBar(SnackBar(content: Text(l10n.studioExportSuccess)));
    } catch (_) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(l10n.studioExportError)));
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final data = widget.data;
    final canDownload = data.canDownload && studioGraphicSpec(data) != null;
    final formatSize = data.graphicFormat.size;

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
              CrewText.labelSmall(l10n.studioPreviewEyebrow),
              CrewText.bodySmall(
                l10n.studioPreviewDimensions(
                  formatSize.width.toInt(),
                  formatSize.height.toInt(),
                ),
              ),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewGlass(
            borderRadius: CasacrewRadius.brField,
            padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (studioGraphicSpec(data) case final spec?)
                  GraphicPreview(spec: spec)
                else
                  const Icon(Icons.image_outlined, size: CasacrewIconSize.xl),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
                CrewText.titleMedium(
                  data.canDownload ? data.title : l10n.studioPreviewEmptyTitle,
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                CrewText.bodySmall(
                  data.canDownload
                      ? '${data.city}${data.area.isNotEmpty ? ' · ${data.area}' : ''}'
                      : l10n.studioPreviewEmptySubtitle,
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                CrewButton(
                  label: l10n.studioTryDemoAction,
                  style: CrewButtonStyle.secondary,
                  onPressed: () =>
                      widget.onIntent(const StudioDemoDataRequested()),
                ),
              ],
            ),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewSegmentedControl<GraphicExportFormat>(
            selected: _selectedFormat,
            onChanged: (format) => setState(() => _selectedFormat = format),
            options: [
              CrewOptionItem(
                value: GraphicExportFormat.png,
                label: l10n.studioExportPngLabel,
              ),
              CrewOptionItem(
                value: GraphicExportFormat.jpg,
                label: l10n.studioExportJpgLabel,
              ),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewButton(
            label: l10n.studioDownloadAction,
            style: CrewButtonStyle.primary,
            expand: true,
            loading: _isExporting,
            enabled: canDownload && !_isExporting,
            onPressed: canDownload && !_isExporting
                ? () => _export(l10n)
                : null,
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          Row(
            children: [
              Expanded(
                child: CrewButton(
                  label: l10n.studioPreparePost,
                  style: CrewButtonStyle.secondary,
                  expand: true,
                  enabled: canDownload,
                  onPressed: canDownload
                      ? () =>
                            widget.onIntent(const StudioPrepareSocialPostRequested())
                      : null,
                ),
              ),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
              Expanded(
                child: CrewButton(
                  label: l10n.studioSaveDraft,
                  style: CrewButtonStyle.secondary,
                  expand: true,
                  enabled: canDownload,
                  onPressed: canDownload ? () {} : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          Center(
            child: CrewButton(
              label: l10n.studioMyDraftsLink,
              style: CrewButtonStyle.text,
              onPressed: () {},
            ),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodySmall(l10n.studioPreviewFooter),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          Center(
            child: CrewButton(
              label: l10n.studioCopyPostData,
              style: CrewButtonStyle.text,
              enabled: canDownload,
              onPressed: canDownload ? () {} : null,
            ),
          ),
        ],
      ),
    );
  }
}

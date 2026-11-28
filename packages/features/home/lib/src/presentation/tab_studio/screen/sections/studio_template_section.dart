import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/studio_event.dart';
import '../../uimodel/studio_state.dart';
import '../studio_graphic_spec.dart';

/// Tab 2 — Template e post: carosello template e opzioni di impaginazione.
class StudioTemplateSection extends StatefulWidget {
  const StudioTemplateSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final StudioData data;
  final void Function(StudioIntent intent) onIntent;

  @override
  State<StudioTemplateSection> createState() => _StudioTemplateSectionState();
}

class _StudioTemplateSectionState extends State<StudioTemplateSection> {
  late final TextEditingController _soldDaysController = TextEditingController(
    text: widget.data.soldInDays,
  );

  @override
  void didUpdateWidget(covariant StudioTemplateSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_soldDaysController.text != widget.data.soldInDays) {
      _soldDaysController.text = widget.data.soldInDays;
    }
  }

  @override
  void dispose() {
    _soldDaysController.dispose();
    super.dispose();
  }

  Future<void> _pickOpenHouseDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.data.openHouseDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
    );
    if (picked == null || !mounted) return;
    widget.onIntent(StudioPostOptionsChanged(openHouseDate: picked));
  }

  Future<void> _pickOpenHouseTime({required bool isStart}) async {
    final raw = isStart ? widget.data.openHouseStart : widget.data.openHouseEnd;
    final parts = raw.split(':');
    final initial = TimeOfDay(
      hour: int.tryParse(parts.firstOrNull ?? '') ?? (isStart ? 10 : 13),
      minute: int.tryParse(parts.length > 1 ? parts[1] : '') ?? 0,
    );
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked == null || !mounted) return;
    final formatted =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    widget.onIntent(
      isStart
          ? StudioPostOptionsChanged(openHouseStart: formatted)
          : StudioPostOptionsChanged(openHouseEnd: formatted),
    );
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  Widget _buildTemplateCard(HomeLocalizations l10n, GraphicTemplate template) {
    final thumbnail = studioTemplateThumbnail(widget.data, template);
    final available = thumbnail != null;
    final selected = widget.data.templateId == template.id;
    return CrewMediaCard(
      media: thumbnail != null
          ? Center(child: GraphicPreview(spec: thumbnail))
          : null,
      badgeLabel: !available
          ? l10n.studioTemplateComingSoon
          : selected
          ? l10n.studioTemplateSelected
          : null,
      badgeTone: selected ? CrewStatusTone.success : CrewStatusTone.neutral,
      title: template.name,
      subtitle: template.description,
      isSelected: selected,
      onTap: available && !selected
          ? () => widget.onIntent(StudioTemplateSelected(template.id))
          : null,
    );
  }

  Widget _buildPostOptionsCard(HomeLocalizations l10n) {
    final d = widget.data;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          CrewSelectField<PostKind>(
            label: l10n.studioPostKindLabel,
            value: d.postKind,
            items: [
              DropdownMenuItem(
                value: PostKind.nuovo,
                child: Text(l10n.studioPostKindNew),
              ),
              DropdownMenuItem(
                value: PostKind.openHouse,
                child: Text(l10n.studioPostKindOpenHouse),
              ),
              DropdownMenuItem(
                value: PostKind.venduto,
                child: Text(l10n.studioPostKindSold),
              ),
            ],
            onChanged: (v) {
              if (v != null) {
                widget.onIntent(StudioPostOptionsChanged(postKind: v));
              }
            },
          ),
          if (d.postKind == PostKind.openHouse) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewDropdownField(
              label: l10n.studioOpenHouseDateLabel,
              valueText: d.openHouseDate != null
                  ? _formatDate(d.openHouseDate!)
                  : l10n.studioOpenHouseDateHint,
              onTap: _pickOpenHouseDate,
            ),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            Row(
              children: [
                Expanded(
                  child: CrewDropdownField(
                    label: l10n.studioOpenHouseStartLabel,
                    valueText: d.openHouseStart,
                    onTap: () => _pickOpenHouseTime(isStart: true),
                  ),
                ),
                const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
                Expanded(
                  child: CrewDropdownField(
                    label: l10n.studioOpenHouseEndLabel,
                    valueText: d.openHouseEnd,
                    onTap: () => _pickOpenHouseTime(isStart: false),
                  ),
                ),
              ],
            ),
          ],
          if (d.postKind == PostKind.venduto) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewTextField(
              label: l10n.studioSoldDaysLabel,
              controller: _soldDaysController,
              hintText: l10n.studioSoldDaysHint,
              keyboardType: TextInputType.number,
              onChanged: (v) =>
                  widget.onIntent(StudioPostOptionsChanged(soldInDays: v)),
            ),
          ],
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewSelectField<GraphicFormat>(
            label: l10n.studioFormatLabel,
            value: d.graphicFormat,
            items: [
              DropdownMenuItem(
                value: GraphicFormat.verticale,
                child: Text(l10n.studioFormatVertical),
              ),
              DropdownMenuItem(
                value: GraphicFormat.quadrato,
                child: Text(l10n.studioFormatSquare),
              ),
              DropdownMenuItem(
                value: GraphicFormat.storia,
                child: Text(l10n.studioFormatStory),
              ),
            ],
            onChanged: (v) {
              if (v != null) {
                widget.onIntent(StudioPostOptionsChanged(graphicFormat: v));
              }
            },
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewText.bodySmall(l10n.studioTemplateHint),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodySmall(l10n.studioCropHint),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewSlider(
            label: l10n.studioCropXLabel,
            valueLabel: l10n.studioPercentValue(d.cropX.round()),
            value: d.cropX,
            onChanged: (v) =>
                widget.onIntent(StudioPostOptionsChanged(cropX: v)),
          ),
          CrewSlider(
            label: l10n.studioCropYLabel,
            valueLabel: l10n.studioPercentValue(d.cropY.round()),
            value: d.cropY,
            onChanged: (v) =>
                widget.onIntent(StudioPostOptionsChanged(cropY: v)),
          ),
          CrewSwitchRow(
            label: l10n.studioShowPriceLabel,
            value: d.showPrice,
            onChanged: (v) =>
                widget.onIntent(StudioPostOptionsChanged(showPrice: v)),
          ),
          CrewSwitchRow(
            label: l10n.studioShowFactsLabel,
            value: d.showFacts,
            onChanged: (v) =>
                widget.onIntent(StudioPostOptionsChanged(showFacts: v)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final data = widget.data;
    if (data.templatesFailed) {
      return CrewErrorState(
        title: l10n.studioTemplatesErrorTitle,
        message: l10n.studioTemplatesErrorMessage,
        retryLabel: l10n.studioRetry,
        onRetry: () => widget.onIntent(const InitStudio()),
      );
    }
    if (data.templates.isEmpty) return const CrewLoading();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < data.templates.length; i++) ...[
                  if (i > 0)
                    const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                  SizedBox(
                    width: 184,
                    child: _buildTemplateCard(l10n, data.templates[i]),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        _buildPostOptionsCard(l10n),
      ],
    );
  }
}

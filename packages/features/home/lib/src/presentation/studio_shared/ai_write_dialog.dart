import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../tab_team/screen/widgets/team_labels.dart';

/// Dialog «Crea con l'AI»: tono e, se [askBrief], di cosa parlare.
/// Lo usano Contenuti social (titolo, testo e didascalia) e il dettaglio
/// bozza (solo didascalia). [replaceWarning]: cosa verrà sostituito, se c'è
/// già del testo. Restituisce (brief, tono) — brief vuoto se non chiesto —
/// oppure null se si annulla.
Future<(String, Character)?> showAiWriteDialog(
  BuildContext context, {
  required Character tone,
  bool askBrief = true,
  String? replaceWarning,
}) => showDialog<(String, Character)>(
  context: context,
  builder: (_) => _AiWriteDialog(
    tone: tone,
    askBrief: askBrief,
    replaceWarning: replaceWarning,
  ),
);

class _AiWriteDialog extends StatefulWidget {
  const _AiWriteDialog({
    required this.tone,
    required this.askBrief,
    required this.replaceWarning,
  });

  final Character tone;
  final bool askBrief;
  final String? replaceWarning;

  @override
  State<_AiWriteDialog> createState() => _AiWriteDialogState();
}

class _AiWriteDialogState extends State<_AiWriteDialog> {
  final _brief = TextEditingController();
  late Character _tone = widget.tone;

  static const _gap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingM);

  @override
  void dispose() {
    _brief.dispose();
    super.dispose();
  }

  bool get _canCreate => !widget.askBrief || _brief.text.trim().isNotEmpty;

  void _create() {
    if (!_canCreate) return;
    Navigator.of(context).pop((_brief.text.trim(), _tone));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: CrewBreakpoints.panelDialogWidth),
        child: CrewGlass(
          level: CrewGlassLevel.overlay,
          borderRadius: CasacrewRadius.brDialog,
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CrewText.titleLarge(l10n.postAiTitle),
                _gap,
                if (widget.askBrief) ...[
                  CrewTextArea(
                    label: l10n.postAiBriefLabel,
                    controller: _brief,
                    hintText: l10n.postAiBriefHint,
                  ),
                  _gap,
                ],
                CrewText.labelLarge(l10n.postAiTone),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
                CrewSegmentedControl<Character>(
                  semanticLabel: l10n.postAiTone,
                  options: [
                    for (final c in Character.values)
                      CrewOptionItem(value: c, label: l10n.teamCharacter(c)),
                  ],
                  selected: _tone,
                  onChanged: (c) => setState(() => _tone = c),
                ),
                if (widget.replaceWarning case final warning?) ...[
                  _gap,
                  CrewText.bodySmall(warning),
                ],
                _gap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CrewButton(
                      label: l10n.postAiCancel,
                      style: CrewButtonStyle.text,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(width: CasacrewSpacing.kCasacrewSpacingXS),
                    ValueListenableBuilder(
                      valueListenable: _brief,
                      builder: (_, _, _) => CrewButton(
                        label: l10n.postAiCreate,
                        icon: Icons.auto_awesome,
                        enabled: _canCreate,
                        onPressed: _create,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

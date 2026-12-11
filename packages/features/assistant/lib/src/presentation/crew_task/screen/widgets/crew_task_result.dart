import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter/material.dart';

import '../../../shared/crew_labels.dart';
import '../../event/crew_task_event.dart';
import '../../uimodel/crew_task_state.dart';
import '../../../../domain/domain.dart';

/// Il testo preparato in un campo modificabile, con Rigenera e Copia.
///
/// È stateful solo per il `TextEditingController`: il testo vero sta nel
/// ViewModel. Il campo si riallinea quando cambia `textRevision` (testo
/// nuovo), non a ogni lettera, così le modifiche a mano non si perdono.
class CrewTaskResult extends StatefulWidget {
  const CrewTaskResult({super.key, required this.data, required this.onIntent});

  final CrewTaskData data;
  final ValueChanged<CrewTaskIntent> onIntent;

  @override
  State<CrewTaskResult> createState() => _CrewTaskResultState();
}

class _CrewTaskResultState extends State<CrewTaskResult> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.data.result?.text ?? '',
  );

  @override
  void didUpdateWidget(CrewTaskResult old) {
    super.didUpdateWidget(old);
    // Un testo nuovo (Rigenera, cambio di tono) sostituisce quello nel campo;
    // le modifiche a mano invece restano dove sono.
    if (old.data.textRevision != widget.data.textRevision) {
      _controller.text = widget.data.result?.text ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AssistantLocalizations.of(context)!;
    final data = widget.data;
    final tone = l10n.character(data.tone);
    final fromAi = data.result?.origin == TextOrigin.ai;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            CrewStatusChip(
              label: fromAi ? l10n.crewTaskFromAi(tone) : l10n.crewTaskFromTemplate(tone),
              tone: fromAi ? CrewStatusTone.info : CrewStatusTone.neutral,
            ),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
            Expanded(child: CrewText.bodySmall(l10n.crewTaskEditable)),
          ],
        ),
        if (data.aiFellBack) ...[
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingSM),
          CrewInlineNotice(
            message: l10n.crewTaskAiFallback,
            tone: CrewNoticeTone.warning,
          ),
        ],
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingSM),
        CrewTextArea(
          label: l10n.crewTaskText,
          controller: _controller,
          maxLines: 14,
          onChanged: (v) => widget.onIntent(CrewTaskTextChanged(v)),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        Row(
          children: [
            Expanded(
              child: CrewButton(
                label: l10n.crewTaskRegenerate,
                style: CrewButtonStyle.secondary,
                expand: true,
                loading: data.isGenerating,
                enabled: data.canGenerate,
                onPressed: () => widget.onIntent(const CrewTaskGenerateRequested()),
              ),
            ),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
            Expanded(
              child: CrewButton(
                label: l10n.crewTaskCopy,
                icon: Icons.copy_rounded,
                expand: true,
                onPressed: () => widget.onIntent(const CrewTaskCopyRequested()),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

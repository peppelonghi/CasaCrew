import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter/material.dart';

import '../../../shared/crew_labels.dart';
import '../../event/crew_task_event.dart';
import '../../uimodel/crew_task_state.dart';
import 'crew_task_result.dart';
import '../../../../domain/domain.dart';

/// Il modulo dell'attività dall'alto in basso: con chi, immobile, cliente
/// (solo se serve), tono, chi scrive (modello o AI), e poi il bottone o il
/// testo preparato ([CrewTaskResult]).
class CrewTaskContent extends StatelessWidget {
  const CrewTaskContent({super.key, required this.data, required this.onIntent});

  final CrewTaskData data;
  final ValueChanged<CrewTaskIntent> onIntent;

  static const _gap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingL);

  @override
  Widget build(BuildContext context) {
    final l10n = AssistantLocalizations.of(context)!;
    final member = data.member;
    return ListView(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      children: [
        if (member != null)
          Row(
            children: [
              CrewAvatar(initials: crewInitials(member.name)),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingSM),
              Expanded(
                child: CrewText.bodyMedium(
                  l10n.crewTaskWith(member.name, l10n.role(member.role)),
                ),
              ),
            ],
          ),
        _gap,
        CrewText.labelLarge(l10n.crewTaskProperty),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        _Properties(data: data, onIntent: onIntent, l10n: l10n),
        if (data.needsClient) ...[
          _gap,
          CrewTextField(
            label: l10n.crewTaskClientName,
            hintText: l10n.crewTaskClientHint,
            errorText: data.clientError ? l10n.crewTaskClientMissing : null,
            textInputAction: TextInputAction.done,
            onChanged: (v) => onIntent(CrewTaskClientChanged(v)),
          ),
        ],
        _gap,
        CrewText.labelLarge(l10n.crewTaskTone(member?.name ?? '')),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewSegmentedControl<Character>(
          semanticLabel: l10n.crewTaskTone(member?.name ?? ''),
          options: [
            for (final c in Character.values)
              CrewOptionItem(value: c, label: l10n.character(c)),
          ],
          selected: data.tone,
          onChanged: (c) => onIntent(CrewTaskToneChanged(c)),
        ),
        _gap,
        CrewText.labelLarge(l10n.crewTaskSource),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewSegmentedControl<TextOrigin>(
          semanticLabel: l10n.crewTaskSource,
          options: [
            CrewOptionItem(value: TextOrigin.template, label: l10n.crewTaskSourceTemplate),
            CrewOptionItem(value: TextOrigin.ai, label: l10n.crewTaskSourceAi),
          ],
          selected: data.source,
          onChanged: (s) => onIntent(CrewTaskSourceChanged(s)),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewText.bodySmall(
          data.source == TextOrigin.ai
              ? l10n.crewTaskSourceAiHint
              : l10n.crewTaskSourceTemplateHint,
        ),
        _gap,
        if (data.result == null)
          CrewButton(
            label: l10n.crewTaskGenerate,
            size: CrewButtonSize.large,
            expand: true,
            loading: data.isGenerating,
            enabled: data.canGenerate,
            onPressed: () => onIntent(const CrewTaskGenerateRequested()),
          )
        else
          CrewTaskResult(data: data, onIntent: onIntent),
      ],
    );
  }
}

/// Lista degli immobili delle bozze, con la spunta su quello scelto; oppure
/// caricamento, vuoto o errore.
class _Properties extends StatelessWidget {
  const _Properties({required this.data, required this.onIntent, required this.l10n});

  final CrewTaskData data;
  final ValueChanged<CrewTaskIntent> onIntent;
  final AssistantLocalizations l10n;

  @override
  Widget build(BuildContext context) => switch (data.propertiesStatus) {
    CrewTaskPropertiesStatus.loading => CrewStateView(
      kind: CrewStateKind.loading,
      message: l10n.crewTaskProperty,
    ),
    CrewTaskPropertiesStatus.empty => CrewStateView(
      kind: CrewStateKind.empty,
      message: l10n.crewTaskNoProperties,
    ),
    CrewTaskPropertiesStatus.error => CrewStateView(
      kind: CrewStateKind.error,
      message: l10n.crewTaskPropertiesError,
    ),
    CrewTaskPropertiesStatus.list => CrewListPanel(
      children: [
        for (var i = 0; i < data.properties.length; i++)
          CrewListRow(
            title: data.properties[i].property.title.trim().isEmpty
                ? l10n.crewTaskProperty
                : data.properties[i].property.title,
            subtitle: data.properties[i].property.city,
            showChevron: false,
            trailing: i == data.selectedProperty
                ? const CasacrewIcon(Icons.check_rounded)
                : null,
            onTap: () => onIntent(CrewTaskPropertySelected(i)),
          ),
      ],
    ),
  };
}

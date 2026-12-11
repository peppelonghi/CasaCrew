import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter/material.dart';

import '../../../shared/crew_labels.dart';
import '../../event/crew_member_edit_event.dart';
import '../../uimodel/crew_member_edit_state.dart';

/// Avatar, campo nome, scelta del carattere e "Salva". È stateful solo per il
/// controller del nome, inizializzato una volta con il nome salvato.
class CrewMemberEditContent extends StatefulWidget {
  const CrewMemberEditContent({super.key, required this.data, required this.onIntent});

  final CrewMemberEditData data;
  final ValueChanged<CrewMemberEditIntent> onIntent;

  @override
  State<CrewMemberEditContent> createState() => _CrewMemberEditContentState();
}

class _CrewMemberEditContentState extends State<CrewMemberEditContent> {
  late final TextEditingController _name = TextEditingController(text: widget.data.name);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AssistantLocalizations.of(context)!;
    final data = widget.data;
    final shownName = data.name.trim().isEmpty ? data.member!.name : data.name.trim();
    return ListView(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      children: [
        Center(child: CrewAvatar(initials: crewInitials(shownName), size: CasacrewIconSize.giant)),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
        CrewTextField(
          label: l10n.crewMemberName,
          controller: _name,
          maxLength: CrewMember.nameMaxLength,
          errorText: data.nameError ? l10n.crewMemberNameMissing : null,
          textInputAction: TextInputAction.done,
          onChanged: (v) => widget.onIntent(CrewMemberNameChanged(v)),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
        CrewText.labelLarge(l10n.crewMemberCharacter),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewSegmentedControl<Character>(
          semanticLabel: l10n.crewMemberCharacter,
          options: [
            for (final c in Character.values)
              CrewOptionItem(value: c, label: l10n.character(c)),
          ],
          selected: data.character,
          onChanged: (c) => widget.onIntent(CrewMemberCharacterChanged(c)),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewText.bodySmall(l10n.crewMemberCharacterHint(shownName)),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXL),
        CrewButton(
          label: l10n.crewMemberSave,
          size: CrewButtonSize.large,
          expand: true,
          loading: data.isSaving,
          onPressed: () => widget.onIntent(const CrewMemberSaveRequested()),
        ),
      ],
    );
  }
}

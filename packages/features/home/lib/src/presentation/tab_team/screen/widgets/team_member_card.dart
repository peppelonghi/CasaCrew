import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

/// Card di un membro: avatar, nome, "ruolo · carattere", matita e una riga
/// per ogni attività. Riceve testi già tradotti: non conosce il dominio.
class TeamMemberCard extends StatelessWidget {
  const TeamMemberCard({
    super.key,
    required this.initials,
    required this.name,
    required this.subtitle,
    required this.editLabel,
    required this.tasks,
    required this.onEdit,
    required this.onTask,
  });

  final String initials;
  final String name;
  final String subtitle;
  final String editLabel;
  final List<String> tasks;
  final VoidCallback onEdit;
  final ValueChanged<int> onTask;

  @override
  Widget build(BuildContext context) => CrewGlass(
    padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            CrewAvatar(initials: initials),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingSM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CrewText.titleMedium(name),
                  CrewText.bodySmall(subtitle),
                ],
              ),
            ),
            CrewIconButton(
              icon: Icons.edit_outlined,
              semanticLabel: editLabel,
              onPressed: onEdit,
            ),
          ],
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingSM),
        CrewListPanel(
          children: [
            for (var i = 0; i < tasks.length; i++)
              CrewListRow(title: tasks[i], onTap: () => onTask(i)),
          ],
        ),
      ],
    ),
  );
}

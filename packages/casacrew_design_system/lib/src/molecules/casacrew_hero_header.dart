import 'package:flutter/material.dart';
import '../tokens/crew_colors.dart';
import '../atomic/casacrew_text.dart';
import '../base/model/text_ui_model.dart';

class CasacrewHeroHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onEditPressed;

  const CasacrewHeroHeader({
    super.key,
    required this.title,
    this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 48),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [CrewPalette.background, Theme.of(context).colorScheme.surface],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: CrewPalette.fillSubtle,
                shape: BoxShape.circle,
                border: Border.all(color: CrewPalette.borderGlass),
              ),
              child: const Icon(
                Icons.water_drop,
                size: 56,
                color: CrewPalette.accent,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: CasacrewText(
                    PlainTextUiModel(title),
                    role: CasacrewTextRole.headline,
                    size: CasacrewTextSize.large,
                    color: Colors.white,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                ),
                if (onEditPressed != null) ...[
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(
                      Icons.edit,
                      color: Colors.white70,
                      size: 24,
                    ),
                    onPressed: onEditPressed,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

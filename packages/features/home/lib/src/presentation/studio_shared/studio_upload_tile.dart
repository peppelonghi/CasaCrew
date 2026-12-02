import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

/// Riquadro "carica un'immagine" della firma, comune ai due tab.
class StudioUploadTile extends StatelessWidget {
  const StudioUploadTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: CasacrewRadius.brField,
    onTap: onTap,
    child: CrewGlass(
      borderRadius: CasacrewRadius.brField,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Row(
        children: [
          const Icon(Icons.image_outlined),
          const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CrewText.titleSmall(title),
                CrewText.bodySmall(subtitle),
              ],
            ),
          ),
          const Icon(Icons.upload_outlined),
        ],
      ),
    ),
  );
}

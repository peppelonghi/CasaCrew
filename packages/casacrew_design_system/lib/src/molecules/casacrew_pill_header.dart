import 'dart:ui';
import 'package:flutter/material.dart';

import '../atomic/casacrew_text.dart';
import '../base/model/text_ui_model.dart';

class CasacrewPillHeader extends StatelessWidget {
  final String title;
  final VoidCallback onEditPressed;

  const CasacrewPillHeader({
    super.key,
    required this.title,
    required this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(width: 16),
              CasacrewText(
                PlainTextUiModel(title),
                role: CasacrewTextRole.title,
                size: CasacrewTextSize.large,
                color: Colors.white,
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: onEditPressed,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.edit, color: Colors.white, size: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

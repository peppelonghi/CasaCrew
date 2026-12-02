import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

/// Conferma prima di sostituire il lavoro in corso con una bozza
/// ([opening] = true) o con una grafica nuova.
void showReplaceWorkDialog(
  BuildContext context, {
  required bool opening,
  required VoidCallback onConfirm,
}) {
  final l10n = HomeLocalizations.of(context)!;
  showDialog<void>(
    context: context,
    builder: (dialogContext) => CrewDialog(
      title: opening
          ? l10n.studioReplaceWorkOpenTitle
          : l10n.studioReplaceWorkNewTitle,
      message: l10n.studioReplaceWorkMessage,
      cancelLabel: l10n.studioReplaceWorkCancel,
      confirmLabel: l10n.studioReplaceWorkConfirm,
      destructive: true,
      onCancel: () => Navigator.of(dialogContext).pop(),
      onConfirm: () {
        Navigator.of(dialogContext).pop();
        onConfirm();
      },
    ),
  );
}

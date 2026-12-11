import 'package:flutter/material.dart';
import '../atomic/crew_text.dart';
import '../components/crew_button.dart';
import '../particles/crew_dashed_border.dart';
import '../particles/crew_glass.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_icon_size.dart';
import '../tokens/casacrew_radius.dart';
import '../tokens/casacrew_spacing.dart';
import '../tokens/crew_breakpoints.dart';

/// Centered loading indicator (40px accent ring) with optional status message.
class CrewLoading extends StatelessWidget {
  final String? message;

  const CrewLoading({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: CircularProgressIndicator(
              strokeWidth: 3.5,
              valueColor: AlwaysStoppedAnimation<Color>(crew.link),
              backgroundColor: scheme.outlineVariant,
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: 10),
            CrewText.bodyMedium(message!, textAlign: TextAlign.center),
          ],
        ],
      ),
    );
  }
}

/// Empty state explaining what is missing and offering a useful secondary action.
class CrewEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const CrewEmptyState({
    super.key,
    this.icon = Icons.search_rounded,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: CasacrewIconSize.xxl,
            color: crew.textSecondary,
          ),
          const SizedBox(height: 10),
          CrewText.titleMedium(title, textAlign: TextAlign.center),
          const SizedBox(height: 6),
          CrewText.bodyMedium(message, textAlign: TextAlign.center),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 12),
            CrewButton(
              label: actionLabel!,
              style: CrewButtonStyle.secondary,
              onPressed: onAction,
            ),
          ],
        ],
      ),
    );
  }
}

/// What a [CrewStateView] is telling the user.
enum CrewStateKind { loading, empty, error }

/// Dashed placeholder shown in place of a section's content while it loads,
/// when it has nothing to show, or when it could not be fetched.
class CrewStateView extends StatelessWidget {
  final CrewStateKind kind;
  final String message;
  final String? retryLabel;
  final VoidCallback? onRetry;

  const CrewStateView({
    super.key,
    required this.kind,
    required this.message,
    this.retryLabel,
    this.onRetry,
  });

  static const double _minHeight = 160;

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final showRetry =
        kind == CrewStateKind.error && retryLabel != null && onRetry != null;

    return Semantics(
      liveRegion: true,
      child: CustomPaint(
        foregroundPainter: CrewDashedBorderPainter(color: crew.fieldBorder),
        child: Container(
          constraints: const BoxConstraints(minHeight: _minHeight),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          decoration: BoxDecoration(
            color: crew.fieldFill,
            borderRadius: CasacrewRadius.brField,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (kind == CrewStateKind.loading) ...[
                SizedBox(
                  width: 32,
                  height: 32,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(crew.link),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              CrewText.bodyMedium(message, textAlign: TextAlign.center),
              if (showRetry) ...[
                const SizedBox(height: 10),
                CrewButton(
                  label: retryLabel!,
                  style: CrewButtonStyle.secondary,
                  onPressed: onRetry,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Error state with clear message and retry action.
class CrewErrorState extends StatelessWidget {
  final String title;
  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  const CrewErrorState({
    super.key,
    required this.title,
    required this.message,
    this.retryLabel = 'Riprova',
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            size: CasacrewIconSize.xxl,
            color: scheme.error,
          ),
          const SizedBox(height: 10),
          CrewText.titleMedium(title, textAlign: TextAlign.center),
          const SizedBox(height: 6),
          CrewText.bodyMedium(message, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          CrewButton(
            label: retryLabel,
            icon: Icons.refresh_rounded,
            style: CrewButtonStyle.secondary,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

/// Overlay-level glass dialog with radius 28.
class CrewDialog extends StatelessWidget {
  final String title;
  final String message;
  final String cancelLabel;
  final VoidCallback? onCancel;
  final String confirmLabel;
  final VoidCallback? onConfirm;
  final bool destructive;

  const CrewDialog({
    super.key,
    required this.title,
    required this.message,
    this.cancelLabel = 'Indietro',
    this.onCancel,
    required this.confirmLabel,
    this.onConfirm,
    this.destructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: CrewBreakpoints.dialogWidth),
        child: CrewGlass(
          level: CrewGlassLevel.overlay,
          borderRadius: CasacrewRadius.brDialog,
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CrewText.titleLarge(title),
              const SizedBox(height: 10),
              CrewText.bodyMedium(message),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CrewButton(
                    label: cancelLabel,
                    style: CrewButtonStyle.text,
                    onPressed: onCancel ?? () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 4),
                  CrewButton(
                    label: confirmLabel,
                    style: CrewButtonStyle.text,
                    destructive: destructive,
                    onPressed: onConfirm,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Overlay-level glass dialog that hosts any content (a chat, a form…), for
/// what is a bottom sheet on compact screens and a dialog on wider ones.
///
/// Width [CrewBreakpoints.panelDialogWidth]; height: the screen's 85%, at most
/// [CrewBreakpoints.panelDialogMaxHeight]. The [child] gets a bounded height,
/// so it can use `Expanded`.
class CrewPanelDialog extends StatelessWidget {
  final Widget child;

  const CrewPanelDialog({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 0.85;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: CrewBreakpoints.panelDialogWidth,
          maxHeight: CrewBreakpoints.panelDialogMaxHeight,
        ),
        child: CrewGlass(
          level: CrewGlassLevel.overlay,
          borderRadius: CasacrewRadius.brDialog,
          clipBehavior: Clip.antiAlias,
          height: height,
          child: child,
        ),
      ),
    );
  }
}

/// Single-line pill toast at overlay level with at most one action.
class CrewToast extends StatelessWidget {
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const CrewToast({
    super.key,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: CrewBreakpoints.dialogWidth),
      child: CrewGlass(
        level: CrewGlassLevel.overlay,
        borderRadius: CasacrewRadius.brPill,
        padding: const EdgeInsets.fromLTRB(20, 4, 6, 4),
        child: Row(
          children: [
            Expanded(
              child: CrewText.bodyMedium(
                message,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (actionLabel != null && onAction != null)
              CrewButton(
                label: actionLabel!,
                style: CrewButtonStyle.text,
                onPressed: onAction,
              ),
          ],
        ),
      ),
    );
  }
}

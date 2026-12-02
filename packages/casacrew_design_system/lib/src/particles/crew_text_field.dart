import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../atomic/crew_text.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_icon_size.dart';
import '../tokens/casacrew_radius.dart';

/// Glass-styled text field with label above, radius 14, focus accent border (2px),
/// optional password visibility toggle, error message below, and disabled explanation.
class CrewTextField extends StatefulWidget {
  final String label;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final bool enabled;
  final bool readOnly;
  final bool obscureText;
  final bool isPassword;
  final Widget? trailing;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;
  final Duration debounceDuration;
  final VoidCallback? onTap;
  final int maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;

  const CrewTextField({
    super.key,
    required this.label,
    this.controller,
    this.focusNode,
    this.hintText,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.readOnly = false,
    this.obscureText = false,
    this.isPassword = false,
    this.trailing,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onChanged,
    this.debounceDuration = const Duration(milliseconds: 300),
    this.onTap,
    this.maxLines = 1,
    this.maxLength,
    this.inputFormatters,
  });

  @override
  State<CrewTextField> createState() => _CrewTextFieldState();
}

class _CrewTextFieldState extends State<CrewTextField> {
  late bool _obscured = widget.isPassword || widget.obscureText;
  Timer? _debounce;

  @override
  void didUpdateWidget(covariant CrewTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.obscureText != widget.obscureText && !widget.isPassword) {
      _obscured = widget.obscureText;
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _handleChanged(String value) {
    final onChanged = widget.onChanged;
    if (onChanged == null) return;
    if (widget.debounceDuration <= Duration.zero) {
      onChanged(value);
      return;
    }
    _debounce?.cancel();
    _debounce = Timer(widget.debounceDuration, () {
      if (!mounted) return;
      widget.onChanged?.call(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;
    final caption = hasError ? widget.errorText : widget.helperText;
    final disabledFg = scheme.onSurface.withValues(alpha: 0.38);

    final suffix = widget.isPassword
        ? IconButton(
            onPressed: widget.enabled
                ? () => setState(() => _obscured = !_obscured)
                : null,
            tooltip: _obscured ? 'Mostra password' : 'Nascondi password',
            icon: Icon(
              _obscured
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              size: CasacrewIconSize.m,
              color: crew.textSecondary,
            ),
          )
        : widget.trailing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        CrewText.labelMedium(
          widget.label,
          color: widget.enabled ? scheme.onSurface : disabledFg,
        ),
        const SizedBox(height: 6),
        TextField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          obscureText: widget.isPassword ? _obscured : widget.obscureText,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          autofillHints: widget.autofillHints,
          onChanged: widget.onChanged == null ? null : _handleChanged,
          onTap: widget.onTap,
          maxLines: widget.isPassword ? 1 : widget.maxLines,
          maxLength: widget.maxLength,
          inputFormatters: widget.inputFormatters,
          style: CrewText.styleFor(
            CrewTextRole.bodyLarge,
            context: context,
            color: widget.enabled ? scheme.onSurface : disabledFg,
          ),
          decoration: InputDecoration(
            counterText: widget.maxLength != null ? '' : null,
            hintText: widget.hintText,
            hintStyle: CrewText.styleFor(
              CrewTextRole.bodyLarge,
              context: context,
              color: crew.textSecondary,
            ),
            filled: true,
            fillColor: widget.enabled
                ? crew.fieldFill
                : scheme.onSurface.withValues(alpha: 0.04),
            suffixIcon: suffix,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: CasacrewRadius.brField,
              borderSide: BorderSide(
                color: hasError ? scheme.error : crew.fieldBorder,
                width: hasError
                    ? CasacrewBorderWidth.kCasacrewBorderWidthMedium
                    : CasacrewBorderWidth.kCasacrewBorderWidthThin,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: CasacrewRadius.brField,
              borderSide: BorderSide(
                color: hasError ? scheme.error : crew.fieldBorder,
                width: hasError
                    ? CasacrewBorderWidth.kCasacrewBorderWidthMedium
                    : CasacrewBorderWidth.kCasacrewBorderWidthThin,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: CasacrewRadius.brField,
              borderSide: BorderSide(
                color: scheme.outlineVariant,
                width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: CasacrewRadius.brField,
              borderSide: BorderSide(
                color: hasError ? scheme.error : crew.link,
                width: CasacrewBorderWidth.kCasacrewBorderWidthMedium,
              ),
            ),
          ),
        ),
        if (caption != null && caption.isNotEmpty) ...[
          const SizedBox(height: 6),
          CrewText.bodySmall(
            caption,
            color: hasError ? scheme.error : crew.textSecondary,
          ),
        ],
      ],
    );
  }
}

/// Read-only dropdown trigger built on [CrewTextField].
class CrewDropdownField extends StatelessWidget {
  final String label;
  final String valueText;
  final VoidCallback? onTap;
  final String? helperText;
  final String? errorText;
  final bool enabled;

  const CrewDropdownField({
    super.key,
    required this.label,
    required this.valueText,
    this.onTap,
    this.helperText,
    this.errorText,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return CrewTextField(
      label: label,
      controller: TextEditingController(text: valueText),
      readOnly: true,
      enabled: enabled,
      helperText: helperText,
      errorText: errorText,
      onTap: enabled ? onTap : null,
      trailing: Icon(
        Icons.keyboard_arrow_down_rounded,
        size: CasacrewIconSize.m,
        color: crew.textSecondary,
      ),
    );
  }
}

/// Glass-styled dropdown field matching [CrewTextField]'s exact dimensions and style.
class CrewSelectField<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final bool enabled;

  const CrewSelectField({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final disabledFg = scheme.onSurface.withValues(alpha: 0.38);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        CrewText.labelMedium(
          label,
          color: enabled ? scheme.onSurface : disabledFg,
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<T>(
          key: ValueKey(value),
          initialValue: value,
          items: items,
          onChanged: enabled ? onChanged : null,
          isExpanded: true,
          dropdownColor: crew.glassOverlay,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            size: CasacrewIconSize.m,
            color: crew.textSecondary,
          ),
          style: CrewText.styleFor(
            CrewTextRole.bodyLarge,
            context: context,
            color: enabled ? scheme.onSurface : disabledFg,
          ),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: enabled
                ? crew.fieldFill
                : scheme.onSurface.withValues(alpha: 0.04),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: CasacrewRadius.brField,
              borderSide: BorderSide(
                color: crew.fieldBorder,
                width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: CasacrewRadius.brField,
              borderSide: BorderSide(
                color: crew.fieldBorder,
                width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: CasacrewRadius.brField,
              borderSide: BorderSide(
                color: scheme.outlineVariant,
                width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: CasacrewRadius.brField,
              borderSide: BorderSide(
                color: crew.link,
                width: CasacrewBorderWidth.kCasacrewBorderWidthMedium,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Multiline text area built on [CrewTextField].
class CrewTextArea extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final int maxLines;

  const CrewTextArea({
    super.key,
    required this.label,
    this.controller,
    this.hintText,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.onChanged,
    this.maxLines = 4,
  });

  @override
  Widget build(BuildContext context) {
    return CrewTextField(
      label: label,
      controller: controller,
      hintText: hintText,
      helperText: helperText,
      errorText: errorText,
      enabled: enabled,
      onChanged: onChanged,
      maxLines: maxLines,
    );
  }
}

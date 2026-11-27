import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../tokens/casacrew_spacing.dart';

/// Particle — a styled text input that uses only [ColorScheme] and [TextTheme]
/// tokens from [AppTheme]. No hardcoded colors.
///
/// Supports:
/// - label + hint text
/// - prefix / suffix icons
/// - password toggle (obscure text)
/// - error message
/// - input formatters and keyboard type
///
/// Usage:
/// ```dart
/// CasacrewTextField(
///   controller: _ctrl,
///   label: 'Email',
///   prefixIcon: Icons.email_outlined,
///   keyboardType: TextInputType.emailAddress,
/// )
///
/// CasacrewTextField(
///   label: 'Password',
///   isPassword: true,
///   errorText: 'Incorrect password',
/// )
/// ```
class CasacrewTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixTap;
  final bool isPassword;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final String? errorText;
  final String? helperText;
  final bool enabled;
  final bool readOnly;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final Duration debounceDuration;

  const CasacrewTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.isPassword = false,
    this.keyboardType,
    this.autofillHints,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.helperText,
    this.enabled = true,
    this.readOnly = false,
    this.focusNode,
    this.textInputAction,
    this.debounceDuration = Duration.zero,
  });

  @override
  State<CasacrewTextField> createState() => _CasacrewTextFieldState();
}

class _CasacrewTextFieldState extends State<CasacrewTextField> {
  late bool _obscure;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _onChanged(String value) {
    if (widget.onChanged == null) return;

    if (widget.debounceDuration == Duration.zero) {
      widget.onChanged!(value);
    } else {
      _debounceTimer?.cancel();
      _debounceTimer = Timer(widget.debounceDuration, () {
        widget.onChanged!(value);
      });
    }
  }

  Widget? _buildSuffix(ColorScheme cs) {
    if (widget.isPassword) {
      return IconButton(
        icon: Icon(
          _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          size: 20,
          color: cs.onSurfaceVariant,
        ),
        onPressed: () => setState(() => _obscure = !_obscure),
      );
    }
    if (widget.suffixIcon != null) {
      return IconButton(
        icon: Icon(widget.suffixIcon, size: 20, color: cs.onSurfaceVariant),
        onPressed: widget.onSuffixTap,
      );
    }
    return null;
  }

  Widget? _buildPrefix(ColorScheme cs) {
    if (widget.prefixIcon == null) return null;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: CasacrewSpacing.kCasacrewSpacingS,
      ),
      child: Icon(widget.prefixIcon, size: 20, color: cs.onSurfaceVariant),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return TextField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      onChanged: _onChanged,
      onSubmitted: widget.onSubmitted,
      obscureText: _obscure,
      keyboardType: widget.keyboardType,
      autofillHints: widget.autofillHints,
      textCapitalization: widget.textCapitalization,
      inputFormatters: widget.inputFormatters,
      textInputAction: widget.textInputAction,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      style: theme.textTheme.bodyMedium,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        errorText: widget.errorText,
        helperText: widget.helperText,
        prefixIcon: _buildPrefix(cs),
        prefixIconConstraints: widget.prefixIcon != null
            ? const BoxConstraints(minWidth: 44, minHeight: 44)
            : null,
        suffixIcon: _buildSuffix(cs),
        // Borders come from InputDecorationTheme in AppTheme.
        // Override only to apply error color from ColorScheme.
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: cs.error, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: cs.error, width: 2),
        ),
      ),
    );
  }
}

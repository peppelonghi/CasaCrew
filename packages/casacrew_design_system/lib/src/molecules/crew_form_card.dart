import 'package:flutter/material.dart';
import '../components/crew_button.dart';
import '../particles/crew_glass.dart';
import '../tokens/casacrew_radius.dart';

/// Glass form card for authentication flows (`Accedi`, `Registrati`).
class CrewFormCard extends StatelessWidget {
  final List<Widget> fields;
  final String? forgotLabel;
  final VoidCallback? onForgotPressed;
  final Widget? consent;
  final String submitLabel;
  final VoidCallback? onSubmit;
  final bool loading;

  const CrewFormCard({
    super.key,
    required this.fields,
    this.forgotLabel,
    this.onForgotPressed,
    this.consent,
    required this.submitLabel,
    this.onSubmit,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < fields.length; i++) ...[
            if (i > 0) const SizedBox(height: 14),
            fields[i],
          ],
          if (forgotLabel != null && onForgotPressed != null) ...[
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerRight,
              child: CrewButton(
                label: forgotLabel!,
                style: CrewButtonStyle.text,
                onPressed: onForgotPressed,
              ),
            ),
          ],
          if (consent != null) ...[
            const SizedBox(height: 14),
            consent!,
          ],
          const SizedBox(height: 14),
          CrewButton(
            label: submitLabel,
            style: CrewButtonStyle.primary,
            size: CrewButtonSize.large,
            expand: true,
            loading: loading,
            onPressed: onSubmit,
          ),
        ],
      ),
    );
  }
}

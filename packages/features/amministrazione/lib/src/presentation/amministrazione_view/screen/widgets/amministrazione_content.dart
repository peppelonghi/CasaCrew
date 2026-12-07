import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../../../../l10n/amministrazione_localizations.dart';
import '../../event/amministrazione_event.dart';
import '../../uimodel/amministrazione_state.dart';

/// Shared content for [AmministrazioneCompactLayout] and
/// [AmministrazioneExpandedLayout].
class AmministrazioneContent extends StatefulWidget {
  const AmministrazioneContent({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final AmministrazioneData data;
  final ValueChanged<AmministrazioneIntent> onIntent;

  @override
  State<AmministrazioneContent> createState() => _AmministrazioneContentState();
}

class _AmministrazioneContentState extends State<AmministrazioneContent> {
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.data.email);
  }

  @override
  void didUpdateWidget(covariant AmministrazioneContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.data.email.isEmpty && _emailController.text.isNotEmpty) {
      _emailController.clear();
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AmministrazioneLocalizations.of(context)!;
    final data = widget.data;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        CasacrewSpacing.kCasacrewSpacingM,
        CasacrewSpacing.kCasacrewSpacingL,
        CasacrewSpacing.kCasacrewSpacingM,
        CasacrewSpacing.kCasacrewSpacingXXL,
      ),
      children: [
        CrewHomeHeader(
          eyebrow: l10n.amministrazioneEyebrow,
          title: l10n.amministrazioneHeading,
          subtitle: l10n.amministrazioneSubtitle,
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
        CrewSectionHeader(l10n.amministrazioneSectionHeader),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        if (data.isLoadingOrganizations)
          CrewStateView(
            kind: CrewStateKind.loading,
            message: l10n.amministrazioneLoadingOrganizations,
          )
        else if (data.loadError != null)
          CrewStateView(
            kind: CrewStateKind.error,
            message: l10n.amministrazioneOrganizationsError,
            retryLabel: l10n.amministrazioneRetry,
            onRetry: () => widget.onIntent(const InitAmministrazione()),
          )
        else
          CrewGlass(
            borderRadius: CasacrewRadius.brPanel,
            padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CrewTextField(
                  label: l10n.amministrazioneEmailLabel,
                  controller: _emailController,
                  hintText: l10n.amministrazioneEmailHint,
                  errorText: data.isEmailInvalid
                      ? l10n.amministrazioneEmailError
                      : null,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.email],
                  onChanged: (value) =>
                      widget.onIntent(AmministrazioneEmailChanged(value)),
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                CasacrewDropdown<String>(
                  value: data.selectedOrganizationId,
                  label: l10n.amministrazioneOrganizationLabel,
                  hint: l10n.amministrazioneOrganizationHint,
                  prefixIcon: Icons.business_outlined,
                  items: [
                    for (final org in data.organizations)
                      DropdownMenuItem<String>(
                        value: org.id,
                        child: Text(
                          org.name,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: (value) => widget.onIntent(
                    AmministrazioneOrganizationSelected(value),
                  ),
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
                CrewButton(
                  label: l10n.amministrazioneAddCta,
                  style: CrewButtonStyle.primary,
                  size: CrewButtonSize.large,
                  expand: true,
                  loading: data.isSubmitting,
                  onPressed: data.isSubmitting || data.organizations.isEmpty
                      ? null
                      : () => widget.onIntent(
                          const AmministrazioneInviteSubmitted(),
                        ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

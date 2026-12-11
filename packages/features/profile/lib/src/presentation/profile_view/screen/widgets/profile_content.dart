import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_profile/l10n/profile_localizations.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import '../../event/profile_event.dart';
import '../../uimodel/profile_state.dart';

typedef ProfileCardsLayout = Widget Function(Widget personal, Widget signatures);
typedef ProfilePairLayout = Widget Function(Widget first, Widget second);

class ProfileContent extends StatefulWidget {
  const ProfileContent({
    super.key,
    required this.data,
    required this.cardsLayout,
    required this.pairLayout,
    required this.onIntent,
  });

  final ProfileData data;
  final ProfileCardsLayout cardsLayout;
  final ProfilePairLayout pairLayout;
  final ValueChanged<ProfileIntent> onIntent;

  @override
  State<ProfileContent> createState() => _ProfileContentState();
}

class _ProfileContentState extends State<ProfileContent> {
  ProfileData get _d => widget.data;

  late final TextEditingController _fullNameCtrl =
      TextEditingController(text: _d.fullName);
  late final TextEditingController _roleTitleCtrl =
      TextEditingController(text: _d.roleTitle);
  late final TextEditingController _phoneCtrl =
      TextEditingController(text: _d.phone);
  late final TextEditingController _contactLineCtrl =
      TextEditingController(text: _d.contactLine);

  late final TextEditingController _studioNameCtrl =
      TextEditingController(text: _d.studioName);
  late final TextEditingController _studioRoleCtrl =
      TextEditingController(text: _d.studioRole);
  late final TextEditingController _studioContactCtrl =
      TextEditingController(text: _d.studioContact);
  late final TextEditingController _socialTextCtrl =
      TextEditingController(text: _d.socialText);

  @override
  void didUpdateWidget(covariant ProfileContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync(_fullNameCtrl, _d.fullName);
    _sync(_roleTitleCtrl, _d.roleTitle);
    _sync(_phoneCtrl, _d.phone);
    _sync(_contactLineCtrl, _d.contactLine);
    _sync(_studioNameCtrl, _d.studioName);
    _sync(_studioRoleCtrl, _d.studioRole);
    _sync(_studioContactCtrl, _d.studioContact);
    _sync(_socialTextCtrl, _d.socialText);
  }

  void _sync(TextEditingController c, String value) {
    if (c.text != value) c.text = value;
  }

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _roleTitleCtrl.dispose();
    _phoneCtrl.dispose();
    _contactLineCtrl.dispose();
    _studioNameCtrl.dispose();
    _studioRoleCtrl.dispose();
    _studioContactCtrl.dispose();
    _socialTextCtrl.dispose();
    super.dispose();
  }

  Future<String?> _pickImageRef() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['jpg', 'jpeg', 'png', 'webp'],
    );
    final file = files.singleOrNull;
    if (file == null || !mounted) return null;
    if (kIsWeb) {
      final bytes = await file.readAsBytes();
      return UriData.fromBytes(bytes).toString();
    }
    return file.path;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ProfileLocalizations.of(context)!;
    final personalCard = _buildPersonalCard(l10n);
    final signaturesCard = _buildSignaturesCard(l10n);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: widget.cardsLayout(personalCard, signaturesCard),
    );
  }

  Widget _buildPersonalCard(ProfileLocalizations l10n) {
    final roleField = CrewTextField(
      label: l10n.profileRoleTitleLabel,
      hintText: l10n.profileRoleTitleHint,
      controller: _roleTitleCtrl,
      onChanged: (v) => widget.onIntent(ProfileFieldChanged(roleTitle: v)),
    );
    final phoneField = CrewTextField(
      label: l10n.profilePhoneLabel,
      hintText: l10n.profilePhoneHint,
      controller: _phoneCtrl,
      keyboardType: TextInputType.phone,
      onChanged: (v) => widget.onIntent(ProfileFieldChanged(phone: v)),
    );

    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrewText.titleMedium(l10n.profilePersonalTitle),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodySmall(l10n.profilePersonalSubtitle),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewTextField(
            label: l10n.profileFullNameLabel,
            hintText: l10n.profileFullNameHint,
            controller: _fullNameCtrl,
            onChanged: (v) => widget.onIntent(ProfileFieldChanged(fullName: v)),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          widget.pairLayout(roleField, phoneField),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewTextField(
            label: l10n.profileContactLineLabel,
            hintText: l10n.profileContactLineHint,
            controller: _contactLineCtrl,
            onChanged: (v) =>
                widget.onIntent(ProfileFieldChanged(contactLine: v)),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewTextField(
            label: l10n.profileOrganizationLabel,
            readOnly: true,
            enabled: false,
            controller: TextEditingController(
              text: _d.organizationDisplay(l10n),
            ),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
          CrewButton(
            label: l10n.profileSavePersonalButton,
            style: CrewButtonStyle.primary,
            expand: true,
            loading: _d.isSavingProfile,
            enabled: _d.canSaveProfile,
            onPressed: _d.canSaveProfile
                ? () => widget.onIntent(const ProfileSavePersonalRequested())
                : null,
          ),
        ],
      ),
    );
  }

  Widget _buildSignaturesCard(ProfileLocalizations l10n) {
    final isStudio = _d.selectedSignatureTab == ProfileSignatureTab.studio;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrewText.titleMedium(l10n.profileSignaturesTitle),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodySmall(l10n.profileSignaturesSubtitle),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewSegmentedControl<ProfileSignatureTab>(
            selected: _d.selectedSignatureTab,
            onChanged: (tab) =>
                widget.onIntent(ProfileSignatureTabChanged(tab)),
            options: [
              CrewOptionItem(
                value: ProfileSignatureTab.studio,
                label: l10n.profileTabStudio,
              ),
              CrewOptionItem(
                value: ProfileSignatureTab.social,
                label: l10n.profileTabSocial,
              ),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          if (isStudio)
            ..._buildStudioSignatureFields(l10n)
          else
            ..._buildSocialSignatureFields(l10n),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          ..._buildMediaPair(l10n),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
          CrewButton(
            label: l10n.profileSaveSignaturesButton,
            style: CrewButtonStyle.primary,
            expand: true,
            loading: _d.isSavingSignatures,
            enabled: _d.canSaveSignatures,
            onPressed: _d.canSaveSignatures
                ? () => widget.onIntent(const ProfileSaveSignaturesRequested())
                : null,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildStudioSignatureFields(ProfileLocalizations l10n) {
    final nameField = CrewTextField(
      label: l10n.profileSigNameLabel,
      controller: _studioNameCtrl,
      onChanged: (v) =>
          widget.onIntent(ProfileStudioSignatureChanged(name: v)),
    );
    final roleField = CrewTextField(
      label: l10n.profileSigRoleLabel,
      controller: _studioRoleCtrl,
      onChanged: (v) =>
          widget.onIntent(ProfileStudioSignatureChanged(role: v)),
    );

    return [
      widget.pairLayout(nameField, roleField),
      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
      CrewTextField(
        label: l10n.profileSigContactLabel,
        controller: _studioContactCtrl,
        onChanged: (v) =>
            widget.onIntent(ProfileStudioSignatureChanged(contact: v)),
      ),
    ];
  }

  List<Widget> _buildSocialSignatureFields(ProfileLocalizations l10n) => [
    CrewTextArea(
      label: l10n.profileSocialTextLabel,
      hintText: l10n.profileSocialTextHint,
      controller: _socialTextCtrl,
      onChanged: (v) =>
          widget.onIntent(ProfileSocialSignatureChanged(text: v)),
    ),
  ];

  List<Widget> _buildMediaPair(ProfileLocalizations l10n) {
    final portraitRef = _d.portraitUrl;
    final logoRef = _d.logoUrl;
    final logoDarkRef = _d.logoDarkUrl;
    final portraitBox = _mediaBox(
      title: l10n.profilePortraitTitle,
      subtitle: portraitRef != null
          ? l10n.profilePortraitLoaded
          : l10n.profilePortraitHint,
      ref: portraitRef,
      removeLabel: l10n.profilePortraitRemove,
      onTap: () async {
        final ref = await _pickImageRef();
        if (ref != null) {
          widget.onIntent(ProfileSignatureMediaChanged(portraitUrl: ref));
        }
      },
      onRemove: () => widget.onIntent(
        const ProfileSignatureMediaChanged(clearPortrait: true),
      ),
    );
    final logoBox = _mediaBox(
      title: l10n.profileLogoTitle,
      subtitle:
          logoRef != null ? l10n.profileLogoLoaded : l10n.profileLogoHint,
      ref: logoRef,
      removeLabel: l10n.profileLogoRemove,
      onTap: () async {
        final ref = await _pickImageRef();
        if (ref != null) {
          widget.onIntent(ProfileSignatureMediaChanged(logoUrl: ref));
        }
      },
      onRemove: () => widget.onIntent(
        const ProfileSignatureMediaChanged(clearLogo: true),
      ),
    );
    final logoDarkBox = _mediaBox(
      title: l10n.profileLogoDarkTitle,
      subtitle: logoDarkRef != null
          ? l10n.profileLogoDarkLoaded
          : l10n.profileLogoDarkHint,
      ref: logoDarkRef,
      removeLabel: l10n.profileLogoDarkRemove,
      onTap: () async {
        final ref = await _pickImageRef();
        if (ref != null) {
          widget.onIntent(ProfileSignatureMediaChanged(logoDarkUrl: ref));
        }
      },
      onRemove: () => widget.onIntent(
        const ProfileSignatureMediaChanged(clearLogoDark: true),
      ),
    );

    return [
      widget.pairLayout(portraitBox, logoBox),
      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
      logoDarkBox,
      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
      CrewSwitchRow(
        label: l10n.profileLogoOnDark,
        value: _d.logoOnDark,
        onChanged: (v) =>
            widget.onIntent(ProfileSignatureMediaChanged(logoOnDark: v)),
      ),
    ];
  }

  Widget _mediaBox({
    required String title,
    required String subtitle,
    required String? ref,
    required String removeLabel,
    required VoidCallback onTap,
    required VoidCallback onRemove,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      CrewUploadTile(title: title, helperText: subtitle, onTap: onTap),
      if (ref != null) ...[
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        GraphicImageThumbnail(ref: ref, fit: BoxFit.contain),
        Center(
          child: CrewButton(
            label: removeLabel,
            style: CrewButtonStyle.text,
            onPressed: onRemove,
          ),
        ),
      ],
    ],
  );
}

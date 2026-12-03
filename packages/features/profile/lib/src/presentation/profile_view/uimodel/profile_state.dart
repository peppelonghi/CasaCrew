import 'package:casacrew_profile/l10n/profile_localizations.dart';

enum ProfileSignatureTab { studio, social }

class ProfileData {
  const ProfileData({
    this.userId = '',
    this.fullName = '',
    this.roleTitle = '',
    this.phone = '',
    this.contactLine = '',
    this.defaultOrganizationId,
    this.organizationName = '',
    this.selectedSignatureTab = ProfileSignatureTab.studio,
    this.studioName = '',
    this.studioRole = '',
    this.studioContact = '',
    this.socialText = '',
    this.portraitUrl,
    this.logoUrl,
    this.logoDarkUrl,
    this.logoOnDark = false,
    this.isSavingProfile = false,
    this.isSavingSignatures = false,
    this.hasUnsavedProfileChanges = false,
    this.hasUnsavedSignatureChanges = false,
  });

  final String userId;
  final String fullName;
  final String roleTitle;
  final String phone;
  final String contactLine;
  final String? defaultOrganizationId;
  final String organizationName;

  final ProfileSignatureTab selectedSignatureTab;

  final String studioName;
  final String studioRole;
  final String studioContact;
  final String socialText;

  final String? portraitUrl;
  final String? logoUrl;
  final String? logoDarkUrl;
  final bool logoOnDark;

  final bool isSavingProfile;
  final bool isSavingSignatures;
  final bool hasUnsavedProfileChanges;
  final bool hasUnsavedSignatureChanges;

  bool get canSaveProfile => !isSavingProfile && userId.isNotEmpty;
  bool get canSaveSignatures => !isSavingSignatures && userId.isNotEmpty;

  String organizationDisplay(ProfileLocalizations l10n) {
    final org = organizationName.trim();
    if (org.isEmpty) return l10n.profilePrivateSpace;
    return '$org · ${l10n.profilePrivateSpace}';
  }

  ProfileData copyWith({
    String? userId,
    String? fullName,
    String? roleTitle,
    String? phone,
    String? contactLine,
    String? defaultOrganizationId,
    String? organizationName,
    ProfileSignatureTab? selectedSignatureTab,
    String? studioName,
    String? studioRole,
    String? studioContact,
    String? socialText,
    String? portraitUrl,
    bool clearPortrait = false,
    String? logoUrl,
    bool clearLogo = false,
    String? logoDarkUrl,
    bool clearLogoDark = false,
    bool? logoOnDark,
    bool? isSavingProfile,
    bool? isSavingSignatures,
    bool? hasUnsavedProfileChanges,
    bool? hasUnsavedSignatureChanges,
  }) => ProfileData(
    userId: userId ?? this.userId,
    fullName: fullName ?? this.fullName,
    roleTitle: roleTitle ?? this.roleTitle,
    phone: phone ?? this.phone,
    contactLine: contactLine ?? this.contactLine,
    defaultOrganizationId:
        defaultOrganizationId ?? this.defaultOrganizationId,
    organizationName: organizationName ?? this.organizationName,
    selectedSignatureTab: selectedSignatureTab ?? this.selectedSignatureTab,
    studioName: studioName ?? this.studioName,
    studioRole: studioRole ?? this.studioRole,
    studioContact: studioContact ?? this.studioContact,
    socialText: socialText ?? this.socialText,
    portraitUrl: clearPortrait ? null : (portraitUrl ?? this.portraitUrl),
    logoUrl: clearLogo ? null : (logoUrl ?? this.logoUrl),
    logoDarkUrl: clearLogoDark ? null : (logoDarkUrl ?? this.logoDarkUrl),
    logoOnDark: logoOnDark ?? this.logoOnDark,
    isSavingProfile: isSavingProfile ?? this.isSavingProfile,
    isSavingSignatures: isSavingSignatures ?? this.isSavingSignatures,
    hasUnsavedProfileChanges:
        hasUnsavedProfileChanges ?? this.hasUnsavedProfileChanges,
    hasUnsavedSignatureChanges:
        hasUnsavedSignatureChanges ?? this.hasUnsavedSignatureChanges,
  );
}

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

import '../uimodel/profile_state.dart';

sealed class ProfileIntent extends UiIntent {
  const ProfileIntent();
}

class InitProfile extends ProfileIntent {
  const InitProfile();
}

class ProfileSynced extends ProfileIntent {
  final Profile? profile;
  const ProfileSynced(this.profile);
}

class ProfileStudioSignatureSynced extends ProfileIntent {
  final DraftSignature? signature;
  const ProfileStudioSignatureSynced(this.signature);
}

class ProfileSocialSignatureSynced extends ProfileIntent {
  final DraftSignature? signature;
  const ProfileSocialSignatureSynced(this.signature);
}

class ProfileFieldChanged extends ProfileIntent {
  final String? fullName;
  final String? roleTitle;
  final String? phone;
  final String? contactLine;

  const ProfileFieldChanged({
    this.fullName,
    this.roleTitle,
    this.phone,
    this.contactLine,
  });
}

class ProfileSignatureTabChanged extends ProfileIntent {
  final ProfileSignatureTab tab;
  const ProfileSignatureTabChanged(this.tab);
}

class ProfileStudioSignatureChanged extends ProfileIntent {
  final String? name;
  final String? role;
  final String? contact;

  const ProfileStudioSignatureChanged({
    this.name,
    this.role,
    this.contact,
  });
}

class ProfileSocialSignatureChanged extends ProfileIntent {
  final String? text;

  const ProfileSocialSignatureChanged({this.text});
}

class ProfileSignatureMediaChanged extends ProfileIntent {
  final String? portraitUrl;
  final bool clearPortrait;
  final String? logoUrl;
  final bool clearLogo;
  final String? logoDarkUrl;
  final bool clearLogoDark;
  final bool? logoOnDark;

  const ProfileSignatureMediaChanged({
    this.portraitUrl,
    this.clearPortrait = false,
    this.logoUrl,
    this.clearLogo = false,
    this.logoDarkUrl,
    this.clearLogoDark = false,
    this.logoOnDark,
  });
}

class ProfileSavePersonalRequested extends ProfileIntent {
  const ProfileSavePersonalRequested();
}

class ProfileSaveSignaturesRequested extends ProfileIntent {
  const ProfileSaveSignaturesRequested();
}

class ProfileBackRequested extends ProfileIntent {
  const ProfileBackRequested();
}

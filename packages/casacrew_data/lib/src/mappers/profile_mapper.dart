import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';

import '../sync/sync_field.dart';
import '../sync/sync_mapper.dart';

/// Mappa un profilo tra il database locale, Supabase e il dominio.
final class ProfileSyncMapper implements SyncMapper<ProfileEntity, ProfileDto> {
  const ProfileSyncMapper();

  @override
  ProfileDto toRemote(ProfileEntity entity) => ProfileDto(
        userId: entity.id,
        fullName: entity.fullName,
        roleTitle: entity.roleTitle,
        phone: entity.phone,
        contactLine: entity.contactLine,
        defaultOrganizationId: entity.defaultOrganizationId,
        updatedAt: entity.sync.updatedAt,
      );

  @override
  ProfileEntity toEntity(ProfileDto remote) => ProfileEntity(
        id: remote.userId,
        fullName: remote.fullName,
        roleTitle: remote.roleTitle,
        phone: remote.phone,
        contactLine: remote.contactLine,
        defaultOrganizationId: remote.defaultOrganizationId,
        organizationName: remote.organization?.name,
        organizationSlug: remote.organization?.slug,
        organizationAccentColor: remote.organization?.accentColor,
        sync: SyncMeta(updatedAt: remote.updatedAt),
      );

  @override
  String label(ProfileEntity entity) =>
      entity.fullName?.trim().isNotEmpty == true ? entity.fullName! : entity.id;

  @override
  List<SyncField<ProfileEntity>> get fields => [
        SyncField(
          'fullName',
          (e) => e.fullName,
          (into, from) => into.copyWith(fullName: from.fullName),
        ),
        SyncField(
          'roleTitle',
          (e) => e.roleTitle,
          (into, from) => into.copyWith(roleTitle: from.roleTitle),
        ),
        SyncField(
          'phone',
          (e) => e.phone,
          (into, from) => into.copyWith(phone: from.phone),
        ),
        SyncField(
          'contactLine',
          (e) => e.contactLine,
          (into, from) => into.copyWith(contactLine: from.contactLine),
        ),
        SyncField(
          'defaultOrganizationId',
          (e) => e.defaultOrganizationId,
          (into, from) =>
              into.copyWith(defaultOrganizationId: from.defaultOrganizationId),
        ),
        SyncField(
          'organizationName',
          (e) => e.organizationName,
          (into, from) => into.copyWith(organizationName: from.organizationName),
        ),
        SyncField(
          'organizationSlug',
          (e) => e.organizationSlug,
          (into, from) => into.copyWith(organizationSlug: from.organizationSlug),
        ),
        SyncField(
          'organizationAccentColor',
          (e) => e.organizationAccentColor,
          (into, from) => into.copyWith(
            organizationAccentColor: from.organizationAccentColor,
          ),
        ),
      ];
}

// ── Locale → dominio ────────────────────────────────────────────────────────

extension ProfileEntityMapper on ProfileEntity {
  Profile toDomain() => Profile(
        userId: id,
        fullName: fullName,
        roleTitle: roleTitle,
        phone: phone,
        contactLine: contactLine,
        defaultOrganizationId: defaultOrganizationId,
        organizationName: organizationName,
        organizationSlug: organizationSlug,
        organizationAccentColor: organizationAccentColor,
      );
}

// ── Dominio → locale ────────────────────────────────────────────────────────

extension ProfileDomainMapper on Profile {
  ProfileEntity toEntity() => ProfileEntity(
        id: userId,
        fullName: fullName,
        roleTitle: roleTitle,
        phone: phone,
        contactLine: contactLine,
        defaultOrganizationId: defaultOrganizationId,
        organizationName: organizationName,
        organizationSlug: organizationSlug,
        organizationAccentColor: organizationAccentColor,
      );
}

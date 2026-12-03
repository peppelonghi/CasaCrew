import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';

import '../sync/sync_field.dart';
import '../sync/sync_mapper.dart';
import 'draft_mapper.dart';

/// Mappa una firma tra il database locale, Supabase e il dominio.
final class SignatureSyncMapper implements SyncMapper<SignatureEntity, SignatureDto> {
  const SignatureSyncMapper();

  @override
  SignatureDto toRemote(SignatureEntity entity) => SignatureDto(
        id: entity.id,
        kind: entity.kind,
        name: entity.name,
        role: entity.role,
        contact: entity.contact,
        signatureText: entity.signatureText,
        portraitRef: entity.portraitRef,
        logoRef: entity.logoRef,
        logoDarkRef: entity.logoDarkRef,
        logoOnDark: entity.logoOnDark,
        revision: int.tryParse(entity.sync.updatedAt ?? ''),
      );

  @override
  SignatureEntity toEntity(SignatureDto remote) => SignatureEntity(
        id: remote.id,
        kind: remote.kind,
        name: remote.name,
        role: remote.role,
        contact: remote.contact,
        signatureText: remote.signatureText,
        portraitRef: remote.portraitRef,
        logoRef: remote.logoRef,
        logoDarkRef: remote.logoDarkRef,
        logoOnDark: remote.logoOnDark,
        sync: SyncMeta(updatedAt: remote.updatedAt),
      );

  @override
  String label(SignatureEntity entity) =>
      entity.name?.trim().isNotEmpty == true ? entity.name! : entity.kind;

  @override
  List<SyncField<SignatureEntity>> get fields => [
        SyncField('kind', (e) => e.kind, (into, from) => into.copyWith(kind: from.kind)),
        SyncField('name', (e) => e.name, (into, from) => into.copyWith(name: from.name)),
        SyncField('role', (e) => e.role, (into, from) => into.copyWith(role: from.role)),
        SyncField('contact', (e) => e.contact, (into, from) => into.copyWith(contact: from.contact)),
        SyncField(
          'signatureText',
          (e) => e.signatureText,
          (into, from) => into.copyWith(signatureText: from.signatureText),
        ),
        SyncField(
          'portraitRef',
          (e) => e.portraitRef,
          (into, from) => into.copyWith(portraitRef: from.portraitRef),
        ),
        SyncField(
          'logoRef',
          (e) => e.logoRef,
          (into, from) => into.copyWith(logoRef: from.logoRef),
        ),
        SyncField(
          'logoDarkRef',
          (e) => e.logoDarkRef,
          (into, from) => into.copyWith(logoDarkRef: from.logoDarkRef),
        ),
        SyncField(
          'logoOnDark',
          (e) => e.logoOnDark,
          (into, from) => into.copyWith(logoOnDark: from.logoOnDark),
        ),
      ];
}

// ── Locale → dominio ────────────────────────────────────────────────────────

extension SignatureEntityMapper on SignatureEntity {
  DraftSignature toDomain() => DraftSignature(
        name: name ?? '',
        role: role ?? '',
        contact: contact ?? '',
        text: signatureText ?? '',
        portraitUrl: portraitRef,
        portraitScale: portraitScale ?? 100,
        portraitX: portraitX ?? 0,
        portraitY: portraitY ?? 0,
        logoUrl: logoRef,
        logoDarkUrl: logoDarkRef,
        logoOnDark: logoOnDark ?? false,
      );
}

// ── Dominio → locale ────────────────────────────────────────────────────────

extension DraftSignatureEntityMapper on DraftSignature {
  SignatureEntity toEntity({
    required String id,
    required DraftKind kind,
    String? portraitRef,
    String? logoRef,
    String? logoDarkRef,
  }) =>
      SignatureEntity(
        id: id,
        kind: draftKindCode(kind),
        name: name,
        role: role,
        contact: contact,
        signatureText: text,
        portraitRef: portraitRef ?? portraitUrl,
        portraitScale: portraitScale,
        portraitX: portraitX,
        portraitY: portraitY,
        logoRef: logoRef ?? logoUrl,
        logoDarkRef: logoDarkRef ?? logoDarkUrl,
        logoOnDark: logoOnDark,
      );
}

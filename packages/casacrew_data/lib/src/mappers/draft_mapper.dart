import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';

import '../sync/sync_field.dart';
import '../sync/sync_mapper.dart';

/// Come il sync passa una bozza tra Drift e Supabase. La versione della riga
/// è la `revision` del server, salvata come testo in `updatedAt`.
class DraftSyncMapper implements SyncMapper<DraftEntity, DraftDto> {
  const DraftSyncMapper();

  @override
  DraftDto toRemote(DraftEntity entity) => DraftDto(
        id: entity.id,
        caption: entity.caption,
        format: entity.format,
        kind: entity.kind,
        topic: entity.topic,
        body: entity.body,
        channels: entity.channels,
        placement: entity.placement,
        imagePath: entity.imagePath,
        title: entity.title,
        contract: entity.contract,
        city: entity.city,
        area: entity.area,
        sqm: entity.sqm,
        rooms: entity.rooms,
        baths: entity.baths,
        price: entity.price,
        pricePeriod: entity.pricePeriod,
        energyClass: entity.energyClass,
        referenceCode: entity.referenceCode,
        coverImageUrl: entity.coverImageUrl,
        importedSourceUrl: entity.importedSourceUrl,
        templateId: entity.templateId,
        cropX: entity.cropX,
        cropY: entity.cropY,
        showPrice: entity.showPrice,
        showFacts: entity.showFacts,
        postKind: entity.postKind,
        openHouseDate: entity.openHouseDate,
        openHouseStart: entity.openHouseStart,
        openHouseEnd: entity.openHouseEnd,
        soldInDays: entity.soldInDays,
        brandName: entity.brandName,
        brandRole: entity.brandRole,
        brandContact: entity.brandContact,
        signatureText: entity.signatureText,
        portraitUrl: entity.portraitUrl,
        portraitScale: entity.portraitScale,
        portraitX: entity.portraitX,
        portraitY: entity.portraitY,
        logoUrl: entity.logoUrl,
        logoOnDark: entity.logoOnDark,
        revision: entity.updatedAt == null ? null : int.parse(entity.updatedAt!),
        editedAt: entity.editedAt,
        deletedAt: entity.deletedAt,
      );

  @override
  DraftEntity toEntity(DraftDto remote) => DraftEntity(
        id: remote.id,
        caption: remote.caption,
        format: remote.format,
        kind: remote.kind,
        topic: remote.topic,
        body: remote.body,
        channels: remote.channels,
        placement: remote.placement,
        imagePath: remote.imagePath,
        title: remote.title,
        contract: remote.contract,
        city: remote.city,
        area: remote.area,
        sqm: remote.sqm,
        rooms: remote.rooms,
        baths: remote.baths,
        price: remote.price,
        pricePeriod: remote.pricePeriod,
        energyClass: remote.energyClass,
        referenceCode: remote.referenceCode,
        coverImageUrl: remote.coverImageUrl,
        importedSourceUrl: remote.importedSourceUrl,
        templateId: remote.templateId,
        cropX: remote.cropX,
        cropY: remote.cropY,
        showPrice: remote.showPrice,
        showFacts: remote.showFacts,
        postKind: remote.postKind,
        openHouseDate: remote.openHouseDate,
        openHouseStart: remote.openHouseStart,
        openHouseEnd: remote.openHouseEnd,
        soldInDays: remote.soldInDays,
        brandName: remote.brandName,
        brandRole: remote.brandRole,
        brandContact: remote.brandContact,
        signatureText: remote.signatureText,
        portraitUrl: remote.portraitUrl,
        portraitScale: remote.portraitScale,
        portraitX: remote.portraitX,
        portraitY: remote.portraitY,
        logoUrl: remote.logoUrl,
        logoOnDark: remote.logoOnDark,
        editedAt: remote.editedAt,
        deletedAt: remote.deletedAt,
        sync: SyncMeta(updatedAt: remote.updatedAt),
      );

  @override
  String label(DraftEntity entity) {
    final caption = entity.caption.trim();
    return caption.length <= 40 ? '«$caption»' : '«${caption.substring(0, 40)}…»';
  }

  @override
  List<SyncField<DraftEntity>> get fields => [
        SyncField('caption', (d) => d.caption, (into, from) => into.copyWith(caption: from.caption)),
        SyncField(
          'channels',
          (d) => [...d.channels]..sort(),
          (into, from) => into.copyWith(channels: from.channels),
        ),
        SyncField('format', (d) => d.format, (into, from) => into.copyWith(format: from.format)),
        SyncField('kind', (d) => d.kind, (into, from) => into.copyWith(kind: from.kind)),
        SyncField('topic', (d) => d.topic, (into, from) => into.copyWith(topic: from.topic)),
        SyncField('body', (d) => d.body, (into, from) => into.copyWith(body: from.body)),
        SyncField('placement', (d) => d.placement, (into, from) => into.copyWith(placement: from.placement)),
        SyncField('imagePath', (d) => d.imagePath, (into, from) => into.copyWith(imagePath: from.imagePath)),
        SyncField('title', (d) => d.title, (into, from) => into.copyWith(title: from.title)),
        SyncField('contract', (d) => d.contract, (into, from) => into.copyWith(contract: from.contract)),
        SyncField('city', (d) => d.city, (into, from) => into.copyWith(city: from.city)),
        SyncField('area', (d) => d.area, (into, from) => into.copyWith(area: from.area)),
        SyncField('sqm', (d) => d.sqm, (into, from) => into.copyWith(sqm: from.sqm)),
        SyncField('rooms', (d) => d.rooms, (into, from) => into.copyWith(rooms: from.rooms)),
        SyncField('baths', (d) => d.baths, (into, from) => into.copyWith(baths: from.baths)),
        SyncField('price', (d) => d.price, (into, from) => into.copyWith(price: from.price)),
        SyncField('pricePeriod', (d) => d.pricePeriod, (into, from) => into.copyWith(pricePeriod: from.pricePeriod)),
        SyncField('energyClass', (d) => d.energyClass, (into, from) => into.copyWith(energyClass: from.energyClass)),
        SyncField('referenceCode', (d) => d.referenceCode, (into, from) => into.copyWith(referenceCode: from.referenceCode)),
        SyncField('coverImageUrl', (d) => d.coverImageUrl, (into, from) => into.copyWith(coverImageUrl: from.coverImageUrl)),
        SyncField('importedSourceUrl', (d) => d.importedSourceUrl, (into, from) => into.copyWith(importedSourceUrl: from.importedSourceUrl)),
        SyncField('templateId', (d) => d.templateId, (into, from) => into.copyWith(templateId: from.templateId)),
        SyncField('cropX', (d) => d.cropX, (into, from) => into.copyWith(cropX: from.cropX)),
        SyncField('cropY', (d) => d.cropY, (into, from) => into.copyWith(cropY: from.cropY)),
        SyncField('showPrice', (d) => d.showPrice, (into, from) => into.copyWith(showPrice: from.showPrice)),
        SyncField('showFacts', (d) => d.showFacts, (into, from) => into.copyWith(showFacts: from.showFacts)),
        SyncField('postKind', (d) => d.postKind, (into, from) => into.copyWith(postKind: from.postKind)),
        SyncField('openHouseDate', (d) => d.openHouseDate, (into, from) => into.copyWith(openHouseDate: from.openHouseDate)),
        SyncField('openHouseStart', (d) => d.openHouseStart, (into, from) => into.copyWith(openHouseStart: from.openHouseStart)),
        SyncField('openHouseEnd', (d) => d.openHouseEnd, (into, from) => into.copyWith(openHouseEnd: from.openHouseEnd)),
        SyncField('soldInDays', (d) => d.soldInDays, (into, from) => into.copyWith(soldInDays: from.soldInDays)),
        SyncField('brandName', (d) => d.brandName, (into, from) => into.copyWith(brandName: from.brandName)),
        SyncField('brandRole', (d) => d.brandRole, (into, from) => into.copyWith(brandRole: from.brandRole)),
        SyncField('brandContact', (d) => d.brandContact, (into, from) => into.copyWith(brandContact: from.brandContact)),
        SyncField('signatureText', (d) => d.signatureText, (into, from) => into.copyWith(signatureText: from.signatureText)),
        SyncField('portraitUrl', (d) => d.portraitUrl, (into, from) => into.copyWith(portraitUrl: from.portraitUrl)),
        SyncField('portraitScale', (d) => d.portraitScale, (into, from) => into.copyWith(portraitScale: from.portraitScale)),
        SyncField('portraitX', (d) => d.portraitX, (into, from) => into.copyWith(portraitX: from.portraitX)),
        SyncField('portraitY', (d) => d.portraitY, (into, from) => into.copyWith(portraitY: from.portraitY)),
        SyncField('logoUrl', (d) => d.logoUrl, (into, from) => into.copyWith(logoUrl: from.logoUrl)),
        SyncField('logoOnDark', (d) => d.logoOnDark, (into, from) => into.copyWith(logoOnDark: from.logoOnDark)),
        SyncField('deletedAt', (d) => d.deletedAt, (into, from) => into.copyWith(deletedAt: from.deletedAt)),
      ];
}

// ── Drift → dominio ─────────────────────────────────────────────────────────

extension DraftEntityMapper on DraftEntity {
  Draft toDomain() => Draft(
        id: id,
        caption: caption,
        format: draftFormatFromCode(format),
        subject: _subject(),
        layout: DraftLayout(
          templateId: templateId,
          cropX: cropX,
          cropY: cropY,
        ),
        signature: DraftSignature(
          name: brandName,
          role: brandRole,
          contact: brandContact,
          text: signatureText,
          portraitUrl: portraitUrl,
          portraitScale: portraitScale,
          portraitX: portraitX,
          portraitY: portraitY,
          logoUrl: logoUrl,
          logoOnDark: logoOnDark,
        ),
        channels: {
          for (final c in channels)
            if (DraftChannel.values.asNameMap()[c] case final channel?) channel,
        },
        placement: placement == null ? null : SocialPublishType.values.asNameMap()[placement],
        image: image,
        editedAt: editedAt == null ? null : DateTime.tryParse(editedAt!),
        syncState: switch (syncIssue) {
          SyncIssueCode.conflict => DraftSyncState.conflict,
          SyncIssueCode.rejected => DraftSyncState.rejected,
          _ => pending ? DraftSyncState.pending : DraftSyncState.synced,
        },
        syncIssueReason: syncIssueReason,
      );

  DraftSubject _subject() => switch (draftKindFromCode(kind)) {
        DraftKind.topic => TopicSubject(
            topic: (topic == null ? null : draftTopicFromCode(topic!)) ?? DraftTopic.curiosita,
            title: title ?? '',
            body: body,
            coverImageUrl: coverImageUrl,
          ),
        DraftKind.property => PropertySubject(
            title: title ?? '',
            contract: contract == null ? null : ListingContract.values.asNameMap()[contract],
            city: city,
            area: area,
            sqm: sqm,
            rooms: rooms,
            baths: baths,
            price: price,
            pricePeriod: pricePeriod == null ? null : PricePeriod.values.asNameMap()[pricePeriod],
            energyClass: energyClass,
            referenceCode: referenceCode,
            importedSourceUrl: importedSourceUrl,
            coverImageUrl: coverImageUrl,
            post: switch (postKind) {
              'openHouse' => OpenHousePost(
                  date: openHouseDate == null ? null : DateTime.tryParse(openHouseDate!),
                  start: openHouseStart ?? '10:00',
                  end: openHouseEnd ?? '13:00',
                ),
              'sold' => SoldPost(inDays: soldInDays ?? ''),
              _ => const NewListingPost(),
            },
            showPrice: showPrice ?? true,
            showFacts: showFacts ?? true,
          ),
      };
}

// ── Dominio → Drift ─────────────────────────────────────────────────────────

extension DraftDomainMapper on Draft {
  /// La riga Drift di questa bozza. Il soggetto viene appiattito: i campi
  /// dell'altro ramo restano null. [imagePath], [deletedAt] e [sync] non
  /// esistono nel dominio: arrivano dalla riga già salvata, se c'è.
  DraftEntity toEntity({
    String? imagePath,
    String? editedAt,
    String? deletedAt,
    SyncMeta sync = const SyncMeta(),
  }) {
    final subject = this.subject;
    final property = subject is PropertySubject ? subject : null;
    final topic = subject is TopicSubject ? subject : null;
    final post = property?.post;
    return DraftEntity(
      id: id,
      caption: caption,
      format: draftFormatCode(format),
      kind: draftKindCode(kind),
      topic: topic == null ? null : draftTopicCode(topic.topic),
      body: topic?.body,
      channels: [for (final c in channels) c.name],
      placement: placement?.name,
      imagePath: imagePath,
      image: image,
      title: title,
      contract: property?.contract?.name,
      city: property?.city,
      area: property?.area,
      sqm: property?.sqm,
      rooms: property?.rooms,
      baths: property?.baths,
      price: property?.price,
      pricePeriod: property?.pricePeriod?.name,
      energyClass: property?.energyClass,
      referenceCode: property?.referenceCode,
      coverImageUrl: coverImageUrl,
      importedSourceUrl: property?.importedSourceUrl,
      templateId: layout.templateId,
      cropX: layout.cropX,
      cropY: layout.cropY,
      showPrice: property?.showPrice,
      showFacts: property?.showFacts,
      postKind: switch (post) {
        null => null,
        NewListingPost() => 'newListing',
        OpenHousePost() => 'openHouse',
        SoldPost() => 'sold',
      },
      openHouseDate: post is OpenHousePost ? post.date?.toIso8601String() : null,
      openHouseStart: post is OpenHousePost ? post.start : null,
      openHouseEnd: post is OpenHousePost ? post.end : null,
      soldInDays: post is SoldPost ? post.inDays : null,
      brandName: signature.name,
      brandRole: signature.role,
      brandContact: signature.contact,
      signatureText: signature.text,
      portraitUrl: signature.portraitUrl,
      portraitScale: signature.portraitScale,
      portraitX: signature.portraitX,
      portraitY: signature.portraitY,
      logoUrl: signature.logoUrl,
      logoOnDark: signature.logoOnDark,
      editedAt: editedAt ?? this.editedAt?.toUtc().toIso8601String(),
      deletedAt: deletedAt,
      sync: sync,
    );
  }

  /// La riga Supabase di questa bozza (stesso appiattimento di [toEntity]).
  DraftDto toDto({String? imagePath}) =>
      const DraftSyncMapper().toRemote(toEntity(imagePath: imagePath));
}

// ── Supabase → dominio ──────────────────────────────────────────────────────

extension DraftDtoMapper on DraftDto {
  Draft toDomain() => const DraftSyncMapper().toEntity(this).toDomain();
}

/// I valori di `social_drafts.kind` su Supabase.
String draftKindCode(DraftKind kind) => kind.name;

DraftKind draftKindFromCode(String code) =>
    code == 'topic' ? DraftKind.topic : DraftKind.property;

/// I valori di `social_drafts.topic` su Supabase.
String draftTopicCode(DraftTopic topic) => switch (topic) {
      DraftTopic.curiosita => 'curiosita',
      DraftTopic.consigliVendita => 'consigli_vendita',
      DraftTopic.consigliAcquisto => 'consigli_acquisto',
    };

DraftTopic? draftTopicFromCode(String code) => switch (code) {
      'curiosita' => DraftTopic.curiosita,
      'consigli_vendita' => DraftTopic.consigliVendita,
      'consigli_acquisto' => DraftTopic.consigliAcquisto,
      _ => null,
    };

/// I valori di `graphic_format` su Supabase.
String draftFormatCode(DraftFormat format) => switch (format) {
      DraftFormat.square => 'quadrato',
      DraftFormat.vertical => 'verticale',
      DraftFormat.story => 'storia',
    };

DraftFormat draftFormatFromCode(String code) => switch (code) {
      'quadrato' => DraftFormat.square,
      'storia' => DraftFormat.story,
      _ => DraftFormat.vertical,
    };

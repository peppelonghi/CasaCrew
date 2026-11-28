// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scraped_listing_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScrapedListingDto _$ScrapedListingDtoFromJson(Map<String, dynamic> json) =>
    ScrapedListingDto(
      sourceUrl: json['sourceUrl'] as String,
      title: json['title'] as String? ?? '',
      contract: json['contract'] as String? ?? 'Vendita',
      city: json['city'] as String? ?? '',
      area: json['area'] as String? ?? '',
      sqm: json['sqm'] as String? ?? '',
      rooms: json['rooms'] as String? ?? '',
      baths: json['baths'] as String? ?? '',
      price: json['price'] as String? ?? '',
      pricePeriod: json['pricePeriod'] as String? ?? 'Non indicato',
      energyClass: json['energyClass'] as String? ?? '',
      referenceCode: json['referenceCode'] as String? ?? '',
      coverImageUrl: json['coverImageUrl'] as String?,
      scrapedAt: DateTime.parse(json['scrapedAt'] as String),
      warnings:
          (json['warnings'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ScrapedListingDtoToJson(ScrapedListingDto instance) =>
    <String, dynamic>{
      'sourceUrl': instance.sourceUrl,
      'title': instance.title,
      'contract': instance.contract,
      'city': instance.city,
      'area': instance.area,
      'sqm': instance.sqm,
      'rooms': instance.rooms,
      'baths': instance.baths,
      'price': instance.price,
      'pricePeriod': instance.pricePeriod,
      'energyClass': instance.energyClass,
      'referenceCode': instance.referenceCode,
      'coverImageUrl': instance.coverImageUrl,
      'scrapedAt': instance.scrapedAt.toIso8601String(),
      'warnings': instance.warnings,
    };

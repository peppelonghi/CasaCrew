part of 'draft.dart';

/// Da cosa parte la bozza: un immobile o un argomento.
sealed class DraftSubject extends Equatable {
  const DraftSubject();

  /// Cosa manca o non va in questo soggetto. Vuota se è a posto.
  List<DraftIssue> validate();
}

/// Grafica di un immobile: dati dell'annuncio, prezzo e tipo di post.
final class PropertySubject extends DraftSubject {
  const PropertySubject({
    this.title = '',
    this.contract,
    this.city,
    this.area,
    this.sqm,
    this.rooms,
    this.baths,
    this.price,
    this.pricePeriod,
    this.energyClass,
    this.referenceCode,
    this.importedSourceUrl,
    this.coverImageUrl,
    this.post = const NewListingPost(),
    this.showPrice = true,
    this.showFacts = true,
  });

  final String title;
  final ListingContract? contract;
  final String? city;
  final String? area;
  final String? sqm;
  final String? rooms;
  final String? baths;
  final String? price;
  final PricePeriod? pricePeriod;
  final String? energyClass;
  final String? referenceCode;

  /// Link dell'annuncio importato.
  final String? importedSourceUrl;

  /// Foto dell'immobile.
  final String? coverImageUrl;

  final PropertyPost post;

  /// Mostra il prezzo nella grafica.
  final bool showPrice;

  /// Mostra superficie, locali e bagni nella grafica.
  final bool showFacts;

  @override
  List<DraftIssue> validate() {
    final isSale = (contract ?? ListingContract.sale) == ListingContract.sale;
    return [
      if (title.trim().isEmpty) DraftIssue.missingTitle,
      if ((city ?? '').trim().isEmpty) DraftIssue.missingCity,
      if (!_isPositiveDecimal(sqm)) DraftIssue.invalidSqm,
      if (!_isPositiveInt(rooms)) DraftIssue.invalidRooms,
      if (!_isPositiveInt(baths)) DraftIssue.invalidBaths,
      if (!_isPositiveDecimal(price)) DraftIssue.invalidPrice,
      ...switch (post) {
        NewListingPost() => [if (!isSale) DraftIssue.newListingRequiresSale],
        SoldPost(:final inDays) => [
            if (!_isDaysInRange(inDays)) DraftIssue.soldRequiresDays,
            if (!isSale) DraftIssue.soldRequiresSale,
          ],
        OpenHousePost(:final date, :final start, :final end) => [
            if (date == null) DraftIssue.openHouseMissingDate,
            if (start.compareTo(end) >= 0) DraftIssue.openHouseInvalidTimeRange,
          ],
      },
    ];
  }

  static final RegExp _decimal = RegExp(r'^\d+([.,]\d+)?$');
  static final RegExp _int = RegExp(r'^\d+$');

  /// Vuoto va bene (il campo non compare nella grafica).
  static bool _isPositiveDecimal(String? raw) {
    final v = (raw ?? '').trim();
    if (v.isEmpty) return true;
    if (!_decimal.hasMatch(v)) return false;
    return (double.tryParse(v.replaceAll(',', '.')) ?? 0) > 0;
  }

  static bool _isPositiveInt(String? raw) {
    final v = (raw ?? '').trim();
    if (v.isEmpty) return true;
    if (!_int.hasMatch(v)) return false;
    return (int.tryParse(v) ?? 0) > 0;
  }

  static bool _isDaysInRange(String raw) {
    final days = int.tryParse(raw.trim()) ?? 0;
    return days >= 1 && days <= DraftLimits.soldInDaysMax;
  }

  PropertySubject copyWith({
    String? title,
    ListingContract? contract,
    String? city,
    String? area,
    String? sqm,
    String? rooms,
    String? baths,
    String? price,
    PricePeriod? pricePeriod,
    String? energyClass,
    String? referenceCode,
    String? importedSourceUrl,
    String? coverImageUrl,
    PropertyPost? post,
    bool? showPrice,
    bool? showFacts,
  }) =>
      PropertySubject(
        title: title ?? this.title,
        contract: contract ?? this.contract,
        city: city ?? this.city,
        area: area ?? this.area,
        sqm: sqm ?? this.sqm,
        rooms: rooms ?? this.rooms,
        baths: baths ?? this.baths,
        price: price ?? this.price,
        pricePeriod: pricePeriod ?? this.pricePeriod,
        energyClass: energyClass ?? this.energyClass,
        referenceCode: referenceCode ?? this.referenceCode,
        importedSourceUrl: importedSourceUrl ?? this.importedSourceUrl,
        coverImageUrl: coverImageUrl ?? this.coverImageUrl,
        post: post ?? this.post,
        showPrice: showPrice ?? this.showPrice,
        showFacts: showFacts ?? this.showFacts,
      );

  @override
  List<Object?> get props => [
        title,
        contract,
        city,
        area,
        sqm,
        rooms,
        baths,
        price,
        pricePeriod,
        energyClass,
        referenceCode,
        importedSourceUrl,
        coverImageUrl,
        post,
        showPrice,
        showFacts,
      ];
}

/// Argomento di una bozza [TopicSubject].
enum DraftTopic { curiosita, consigliVendita, consigliAcquisto }

/// Post su un argomento: consiglio, curiosità. Niente prezzo né dati.
final class TopicSubject extends DraftSubject {
  const TopicSubject({
    this.topic = DraftTopic.curiosita,
    this.title = '',
    this.body,
    this.coverImageUrl,
  });

  final DraftTopic topic;
  final String title;

  /// Testo breve sulla grafica, fino a 240 caratteri.
  final String? body;

  /// Foto dell'argomento (caricata o dalla galleria).
  final String? coverImageUrl;

  @override
  List<DraftIssue> validate() => [
        if (title.trim().isEmpty) DraftIssue.missingTitle,
        if (title.length > DraftLimits.topicTitle) DraftIssue.titleTooLong,
        if ((body ?? '').length > DraftLimits.topicBody) DraftIssue.bodyTooLong,
      ];

  TopicSubject copyWith({
    DraftTopic? topic,
    String? title,
    String? body,
    String? coverImageUrl,
  }) =>
      TopicSubject(
        topic: topic ?? this.topic,
        title: title ?? this.title,
        body: body ?? this.body,
        coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      );

  @override
  List<Object?> get props => [topic, title, body, coverImageUrl];
}

/// Tipo di post di un immobile.
sealed class PropertyPost extends Equatable {
  const PropertyPost();
}

/// "Appena messo in vendita".
final class NewListingPost extends PropertyPost {
  const NewListingPost();

  @override
  List<Object?> get props => const [];
}

/// "Open House": giorno e fascia oraria (`HH:mm`).
final class OpenHousePost extends PropertyPost {
  const OpenHousePost({this.date, this.start = '10:00', this.end = '13:00'});

  final DateTime? date;
  final String start;
  final String end;

  @override
  List<Object?> get props => [date, start, end];
}

/// "Venduto in XX giorni".
final class SoldPost extends PropertyPost {
  const SoldPost({this.inDays = ''});

  final String inDays;

  @override
  List<Object?> get props => [inDays];
}

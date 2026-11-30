import 'package:casacrew_common/casacrew_common.dart';

/// Property listing data for graphic rendering. Empty fields are omitted.
class ListingData {
  const ListingData({
    this.title = '',
    this.contract = ListingContract.sale,
    this.city = '',
    this.area = '',
    this.price,
    this.pricePeriod = PricePeriod.none,
    this.sqm,
    this.rooms,
    this.bathrooms,
    this.energy = '',
    this.reference = '',
  });

  final String title;
  final ListingContract contract;
  final String city;
  final String area;
  final double? price;
  final PricePeriod pricePeriod;
  final double? sqm;
  final int? rooms;
  final int? bathrooms;
  final String energy;
  final String reference;

  ListingData copyWith({
    String? title,
    ListingContract? contract,
    String? city,
    String? area,
    double? price,
    PricePeriod? pricePeriod,
    double? sqm,
    int? rooms,
    int? bathrooms,
    String? energy,
    String? reference,
  }) =>
      ListingData(
        title: title ?? this.title,
        contract: contract ?? this.contract,
        city: city ?? this.city,
        area: area ?? this.area,
        price: price ?? this.price,
        pricePeriod: pricePeriod ?? this.pricePeriod,
        sqm: sqm ?? this.sqm,
        rooms: rooms ?? this.rooms,
        bathrooms: bathrooms ?? this.bathrooms,
        energy: energy ?? this.energy,
        reference: reference ?? this.reference,
      );
}

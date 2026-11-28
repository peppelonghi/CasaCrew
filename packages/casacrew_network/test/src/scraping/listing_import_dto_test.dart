import 'package:casacrew_network/casacrew_network.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ImportListingRequestDto.toJson serializza url', () {
    const request = ImportListingRequestDto(
      url: 'https://platinum.remax.it/vendita-appartamento/aci-catena/centro-30721353-2111',
    );
    expect(request.toJson(), {
      'url':
          'https://platinum.remax.it/vendita-appartamento/aci-catena/centro-30721353-2111',
    });
  });

  test('ScrapedListingDto.fromJson deserializza la risposta della Edge Function', () {
    final dto = ScrapedListingDto.fromJson(const {
      'sourceUrl':
          'https://platinum.remax.it/vendita-appartamento/aci-catena/centro-30721353-2111',
      'title': 'Appartamento in vendita a Aci Catena',
      'contract': 'Vendita',
      'city': 'Aci Catena',
      'area': 'Vico Garzia 22',
      'sqm': '114',
      'rooms': '5',
      'baths': '2',
      'price': '99000',
      'pricePeriod': 'Non indicato',
      'energyClass': 'G',
      'referenceCode': '30721353-2111',
      'coverImageUrl':
          'https://doc9yh1c57ux2.cloudfront.net/properties/1096860/06e7c26d1e0b.jpg',
      'scrapedAt': '2026-11-28T10:21:39.712193Z',
      'warnings': <String>[],
    });

    expect(dto.title, 'Appartamento in vendita a Aci Catena');
    expect(dto.city, 'Aci Catena');
    expect(dto.price, '99000');
    expect(dto.energyClass, 'G');
  });
}

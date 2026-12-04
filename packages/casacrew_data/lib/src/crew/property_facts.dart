import 'package:casacrew_domain/casacrew_domain.dart';

/// I dati di un immobile ([PropertySubject], gli stessi delle bozze) già
/// pronti da mettere in un testo: titolo, "a zona, città", "95 m², 3 locali,
/// 1 bagno", prezzo con le migliaia e il periodo.
///
/// I campi vuoti spariscono, così un testo senza prezzo non dice "Prezzo: ".
/// La crea [TemplateTaskGenerator.generate] e la passa a ogni generator.
class PropertyFacts {
  const PropertyFacts(this._p);

  final PropertySubject _p;

  /// Il titolo dell'annuncio, o "l'immobile" se manca.
  String get title => _p.title.trim().isEmpty ? "L'immobile" : _p.title.trim();

  /// "a Ognina, Catania", "a Catania" o vuoto.
  String get place {
    final parts = [_p.area, _p.city]
        .map((v) => (v ?? '').trim())
        .where((v) => v.isNotEmpty)
        .toList();
    return parts.isEmpty ? '' : ' a ${parts.join(', ')}';
  }

  /// "95 m², 3 locali, 1 bagno", o vuoto.
  String get facts {
    String? item(String? raw, String one, String many) {
      final v = (raw ?? '').trim();
      if (v.isEmpty) return null;
      return '$v ${v == '1' ? one : many}';
    }

    return [
      if ((_p.sqm ?? '').trim().isNotEmpty) '${_p.sqm!.trim()} m²',
      item(_p.rooms, 'locale', 'locali'),
      item(_p.baths, 'bagno', 'bagni'),
    ].whereType<String>().join(', ');
  }

  bool get hasPrice => (_p.price ?? '').trim().isNotEmpty;

  /// "239.000 €", "850 €/mese", o vuoto.
  String get price {
    final raw = (_p.price ?? '').trim().replaceAll('.', '').replaceAll(',', '.');
    final value = double.tryParse(raw);
    if (value == null) return (_p.price ?? '').trim();
    final digits = value.round().toString();
    final grouped = digits.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => '.',
    );
    final period = switch (_p.pricePeriod) {
      PricePeriod.month => '/mese',
      PricePeriod.week => '/settimana',
      PricePeriod.day => '/giorno',
      PricePeriod.none || null => '',
    };
    return '$grouped €$period';
  }

  bool get isRent => _p.contract == ListingContract.rent;

  /// Hashtag della città, senza spazi: "#Catania".
  String get cityTag {
    final city = (_p.city ?? '').trim().replaceAll(RegExp(r'\s+'), '');
    return city.isEmpty ? '' : '#$city';
  }
}

import 'package:flutter/painting.dart';

/// Formati di uscita, in pixel reali dell'immagine esportata.
enum GraphicFormat {
  verticale('Post verticale', Size(1080, 1350)),
  quadrato('Post quadrato', Size(1080, 1080)),
  storia('Storia', Size(1080, 1920));

  const GraphicFormat(this.label, this.size);
  final String label;
  final Size size;
}

enum ListingContract { vendita, affitto }

enum PricePeriod {
  nessuno(''),
  mese('/mese'),
  settimana('/settimana'),
  giorno('/giorno');

  const PricePeriod(this.suffix);
  final String suffix;
}

/// Dati dell'immobile. I campi vuoti non compaiono nella grafica.
class ListingData {
  const ListingData({
    this.title = '',
    this.contract = ListingContract.vendita,
    this.city = '',
    this.area = '',
    this.price,
    this.pricePeriod = PricePeriod.nessuno,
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

/// Posizione del ritratto: scala in % (50–200), spostamenti da -100 a 100.
class PortraitLayout {
  const PortraitLayout({this.scale = 100, this.x = 0, this.y = 0});
  final double scale;
  final double x;
  final double y;
}

/// La firma dell'agente.
class AgentBrand {
  const AgentBrand({
    this.name = '',
    this.role = '',
    this.contact = '',
    this.logo,
    this.portrait,
    this.logoOnDark = false,
    this.portraitLayout = const PortraitLayout(),
  });

  final String name;
  final String role;
  final String contact;
  final ImageProvider? logo;

  /// PNG scontornato: la trasparenza viene mantenuta.
  final ImageProvider? portrait;
  final bool logoOnDark;
  final PortraitLayout portraitLayout;
}

enum PostKind { nuovo, openHouse, venduto }

class PostSettings {
  const PostSettings({
    this.kind = PostKind.nuovo,
    this.date,
    this.start,
    this.end,
    this.soldInDays,
  });

  final PostKind kind;
  final DateTime? date;
  final String? start; // HH:mm
  final String? end; // HH:mm
  final int? soldInDays;

  String get heading => switch (kind) {
        PostKind.nuovo => 'APPENA MESSO IN VENDITA',
        PostKind.openHouse => 'OPEN HOUSE',
        PostKind.venduto => 'VENDUTO IN ${soldInDays ?? 'XX'} GIORNI',
      };

  String get detail {
    if (kind != PostKind.openHouse) return '';
    final d = date;
    final day = d == null
        ? 'Data da indicare'
        : '${_two(d.day)}/${_two(d.month)}/${d.year}';
    return '$day · ${start ?? '--:--'} – ${end ?? '--:--'}';
  }

  /// Stesse regole della vecchia app. Stringa vuota = valido.
  String validate(ListingContract contract) {
    if (kind == PostKind.nuovo && contract != ListingContract.vendita) {
      return '“Appena messo in vendita” richiede un immobile in vendita.';
    }
    if (kind == PostKind.venduto) {
      if ((soldInDays ?? 0) < 1) return 'Indica in quanti giorni è stato venduto l’immobile.';
      if (contract != ListingContract.vendita) return 'Per “Venduto” il contratto deve essere Vendita.';
    }
    if (kind == PostKind.openHouse) {
      if (date == null) return 'Indica la data dell’Open House.';
      final s = start, e = end;
      if (s == null || e == null || s.compareTo(e) >= 0) {
        return 'Indica un orario di fine successivo a quello di inizio.';
      }
    }
    return '';
  }
}

/// Inquadratura e opzioni di visualizzazione.
class GraphicSettings {
  const GraphicSettings({
    this.format = GraphicFormat.verticale,
    this.cropX = 50,
    this.cropY = 50,
    this.showPrice = true,
    this.showFacts = true,
  });

  final GraphicFormat format;

  /// 0–100: quale parte della foto mostrare quando viene ritagliata.
  final double cropX;
  final double cropY;
  final bool showPrice;
  final bool showFacts;

  Alignment get photoAlignment => Alignment(cropX / 50 - 1, cropY / 50 - 1);
}

/// "€ 285.000" / "€ 500 /mese". Vuoto se il prezzo manca.
String formatPrice(ListingData data) {
  final p = data.price;
  if (p == null || p <= 0) return '';
  final whole = p.truncate();
  final cents = ((p - whole) * 100).round();
  final digits = whole.toString();
  final buf = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buf.write('.');
    buf.write(digits[i]);
  }
  if (cents > 0) buf.write(',${_two(cents)}');
  final suffix = data.pricePeriod.suffix;
  return '€ $buf${suffix.isEmpty ? '' : ' $suffix'}';
}

String _two(int n) => n.toString().padLeft(2, '0');

String _number(double v) =>
    v == v.truncateToDouble() ? v.toInt().toString() : v.toString().replaceAll('.', ',');

/// "125 MQ", "4 locali", "2 bagni" (solo i valori presenti).
List<String> listingFacts(ListingData d, {String sqmUnit = 'MQ'}) => [
      if (d.sqm != null) '${_number(d.sqm!)} $sqmUnit',
      if (d.rooms != null) '${d.rooms} locali',
      if (d.bathrooms != null) '${d.bathrooms} ${d.bathrooms == 1 ? 'bagno' : 'bagni'}',
    ];

import 'package:flutter/painting.dart';

/// Cosa mostrare nell'elenco delle bozze.
enum DraftListStatus { loading, empty, error, list }

/// Una bozza già pronta da disegnare (testi tradotti e formattati).
class DraftUiModel {
  const DraftUiModel({
    required this.caption,
    required this.meta,
    required this.date,
    this.thumbnail,
  });

  final String caption;

  /// Es. "Instagram · Post · Bozza".
  final String meta;
  final String date;
  final ImageProvider? thumbnail;
}

/// Account social collegati: `null` vuol dire non collegato.
class DraftAccountsUiModel {
  const DraftAccountsUiModel({this.instagram, this.facebook});

  /// Nome del profilo Instagram.
  final String? instagram;

  /// Nome della Pagina Facebook.
  final String? facebook;

  bool get noneConnected => instagram == null && facebook == null;
}

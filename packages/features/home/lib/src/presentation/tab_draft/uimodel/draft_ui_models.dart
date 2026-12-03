import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/painting.dart';

import '../../tab_studio/uimodel/studio_enum_l10n.dart';

/// Cosa mostrare nell'elenco delle bozze.
enum DraftListStatus { loading, empty, error, list }

/// Filtro per tipo nella lista bozze.
enum DraftKindFilter { all, property, topic }

/// Una bozza già pronta da disegnare (testi tradotti e formattati).
class DraftUiModel {
  const DraftUiModel({
    required this.kind,
    required this.caption,
    required this.meta,
    required this.date,
    this.thumbnail,
  });

  final DraftKind kind;
  final String caption;

  /// Es. "Instagram · Post · Bozza".
  final String meta;
  final String date;
  final ImageProvider? thumbnail;

  bool get isProperty => kind == DraftKind.property;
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

extension DraftUiMapper on Draft {
  DraftUiModel toUiModel(HomeLocalizations l10n) {
    final channelsLabel = channels.isEmpty
        ? null
        : [
            if (channels.contains(DraftChannel.instagram))
              l10n.studioSocialInstagram,
            if (channels.contains(DraftChannel.facebook))
              l10n.studioSocialFacebook,
          ].join(' · ');
    final placementLabel = placement?.label(l10n);
    final metaParts = [
      ?channelsLabel,
      ?placementLabel,
      l10n.tabBozze,
    ];
    final edited = editedAt;
    final formattedDate = edited == null
        ? ''
        : '${edited.day.toString().padLeft(2, '0')}/'
            '${edited.month.toString().padLeft(2, '0')}/'
            '${edited.year}';
    return DraftUiModel(
      kind: kind,
      caption: caption,
      meta: metaParts.join(' · '),
      date: formattedDate,
      thumbnail: _thumbnail(),
    );
  }

  ImageProvider? _thumbnail() {
    if (image != null) return MemoryImage(image!);
    final cover = coverImageUrl;
    if (cover != null &&
        (cover.startsWith('http://') || cover.startsWith('https://'))) {
      return NetworkImage(cover);
    }
    return null;
  }
}

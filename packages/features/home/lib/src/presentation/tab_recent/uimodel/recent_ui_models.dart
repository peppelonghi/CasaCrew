import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/painting.dart';

import 'recent_state.dart';

/// Localized text and images for the screen; the draft remains in VM state.
class RecentWorkUiModel {
  const RecentWorkUiModel({
    required this.draft,
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.mediaFormat,
    this.thumbnail,
  });

  final Draft draft;
  final ResourceTextUiModel<HomeLocalizations> kind;
  final TextUiModel title;
  final TextUiModel subtitle;
  final String date;
  final CrewMediaFormat mediaFormat;
  final ImageProvider? thumbnail;
}

extension RecentWorkUiMapper on Draft {
  RecentWorkUiModel toRecentUiModel() {
    final titleText = title.trim();
    final captionText = caption.trim();
    final isProperty = kind == DraftKind.property;
    final edited = editedAt;
    final cover = coverImageUrl;
    return RecentWorkUiModel(
      draft: this,
      kind: isProperty
          ? ResourceTextUiModel<HomeLocalizations>((l) => l.bozzeKindProperty)
          : ResourceTextUiModel<HomeLocalizations>((l) => l.bozzeKindTopic),
      title: titleText.isNotEmpty
          ? PlainTextUiModel(titleText)
          : ResourceTextUiModel<HomeLocalizations>(
              isProperty
                  ? (l) => l.recentPropertyFallback
                  : (l) => l.recentTopicFallback,
            ),
      subtitle: captionText.isNotEmpty
          ? PlainTextUiModel(captionText)
          : ResourceTextUiModel<HomeLocalizations>((l) => l.recentNoCaption),
      date: edited == null
          ? ''
          : '${edited.day.toString().padLeft(2, '0')}/'
                '${edited.month.toString().padLeft(2, '0')}/${edited.year}',
      mediaFormat: switch (format) {
        DraftFormat.square => CrewMediaFormat.square,
        DraftFormat.vertical => CrewMediaFormat.vertical,
        DraftFormat.story => CrewMediaFormat.story,
      },
      thumbnail: image != null
          ? MemoryImage(image!)
          : cover != null &&
                (cover.startsWith('https://') || cover.startsWith('http://'))
          ? NetworkImage(cover)
          : null,
    );
  }
}

extension RecentUiMapper on RecentData {
  RecentWorkUiModel? get featuredUi => featured?.toRecentUiModel();
  List<RecentWorkUiModel> get othersUi => [
    for (final draft in others) draft.toRecentUiModel(),
  ];
}


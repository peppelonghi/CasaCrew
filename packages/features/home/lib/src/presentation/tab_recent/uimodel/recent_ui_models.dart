import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../event/recent_event.dart';
import 'recent_state.dart';

/// Localized text and images for the screen; the draft remains in VM state.
class RecentWorkUiModel {
  const RecentWorkUiModel({
    required this.draft,
    required this.title,
    required this.meta,
    required this.date,
    this.thumbnail,
  });

  final Draft draft;
  final TextUiModel title;

  /// Channels and format, e.g. "Instagram · Post verticale".
  final ResourceTextUiModel<HomeLocalizations> meta;
  final String date;
  final ImageProvider? thumbnail;
}

extension RecentWorkUiMapper on Draft {
  RecentWorkUiModel toRecentUiModel() {
    final titleText = title.trim();
    final isProperty = kind == DraftKind.property;
    final edited = editedAt;
    final cover = coverImageUrl;
    return RecentWorkUiModel(
      draft: this,
      title: titleText.isNotEmpty
          ? PlainTextUiModel(titleText)
          : ResourceTextUiModel<HomeLocalizations>(
              isProperty
                  ? (l) => l.recentPropertyFallback
                  : (l) => l.recentTopicFallback,
            ),
      meta: ResourceTextUiModel<HomeLocalizations>(
        (l) => [
          if (channels.contains(DraftChannel.instagram))
            l.studioSocialInstagram,
          if (channels.contains(DraftChannel.facebook)) l.studioSocialFacebook,
          switch (format) {
            DraftFormat.square => l.studioFormatSquare,
            DraftFormat.vertical => l.studioFormatVertical,
            DraftFormat.story => l.studioFormatStory,
          },
        ].join(' · '),
      ),
      date: edited == null
          ? ''
          : '${edited.day.toString().padLeft(2, '0')}/'
                '${edited.month.toString().padLeft(2, '0')}/${edited.year}',
      thumbnail: image != null
          ? MemoryImage(image!)
          : cover != null &&
                (cover.startsWith('https://') || cover.startsWith('http://'))
          ? NetworkImage(cover)
          : null,
    );
  }
}

/// What the "recent works" section shows for the current status.
sealed class RecentWorksUiModel {
  const RecentWorksUiModel();
}

/// Loading, empty or blocking error: a single message, with an optional retry.
class RecentWorksStateUiModel extends RecentWorksUiModel {
  const RecentWorksStateUiModel({
    required this.kind,
    required this.message,
    this.retryLabel,
  });

  final CrewStateKind kind;
  final ResourceTextUiModel<HomeLocalizations> message;

  /// Present only when the section offers a retry.
  final ResourceTextUiModel<HomeLocalizations>? retryLabel;
}

/// The works grid, optionally preceded by a warning notice (refresh failed
/// but the last known works are still shown).
class RecentWorksListUiModel extends RecentWorksUiModel {
  const RecentWorksListUiModel({
    required this.featured,
    required this.others,
    this.notice,
  });

  final RecentWorkUiModel? featured;
  final List<RecentWorkUiModel> others;
  final ResourceTextUiModel<HomeLocalizations>? notice;
}

extension RecentUiMapper on RecentData {
  RecentWorkUiModel? get featuredUi => works.featured?.toRecentUiModel();
  List<RecentWorkUiModel> get othersUi => [
    for (final draft in works.others) draft.toRecentUiModel(),
  ];

  RecentWorksUiModel get worksUi {
    final featuredWork = featuredUi;
    return switch (works.status) {
      RecentStatus.loading => RecentWorksStateUiModel(
        kind: CrewStateKind.loading,
        message: ResourceTextUiModel<HomeLocalizations>((l) => l.recentLoading),
      ),
      RecentStatus.empty => RecentWorksStateUiModel(
        kind: CrewStateKind.empty,
        message: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentEmptyMessage,
        ),
      ),
      RecentStatus.error when featuredWork == null => RecentWorksStateUiModel(
        kind: CrewStateKind.error,
        message: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentErrorMessage,
        ),
        retryLabel: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.studioRetry,
        ),
      ),
      RecentStatus.error => RecentWorksListUiModel(
        featured: featuredWork,
        others: othersUi,
        notice: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentErrorMessage,
        ),
      ),
      RecentStatus.list => RecentWorksListUiModel(
        featured: featuredWork,
        others: othersUi,
      ),
    };
  }
}

/// Label and icon of each option in the "new work" chooser.
extension RecentNewWorkUiMapper on DraftKind {
  ResourceTextUiModel<HomeLocalizations> get newWorkLabel => switch (this) {
    DraftKind.property => ResourceTextUiModel<HomeLocalizations>(
      (l) => l.recentNewWorkProperty,
    ),
    DraftKind.topic => ResourceTextUiModel<HomeLocalizations>(
      (l) => l.recentNewWorkTopic,
    ),
  };

  IconData get newWorkIcon => switch (this) {
    DraftKind.property => Icons.photo_outlined,
    DraftKind.topic => Icons.edit_note_outlined,
  };
}

class RecentAgendaActionUiModel {
  const RecentAgendaActionUiModel({
    required this.label,
    required this.style,
    required this.intent,
  });

  final ResourceTextUiModel<HomeLocalizations> label;
  final CrewButtonStyle style;
  final RecentIntent intent;
}

class RecentAgendaUiModel {
  const RecentAgendaUiModel({
    required this.label,
    required this.message,
    this.dateLabel,
    this.title,
    this.sourceLabel,
    this.actions = const [],
  });

  final ResourceTextUiModel<HomeLocalizations> label;
  final TextUiModel message;
  final String? dateLabel;
  final TextUiModel? title;
  final String? sourceLabel;
  final List<RecentAgendaActionUiModel> actions;
}

extension RecentAgendaUiMapper on RecentAgendaState {
  RecentAgendaUiModel get agendaUi {
    final openAction = RecentAgendaActionUiModel(
      label: ResourceTextUiModel<HomeLocalizations>(
        (l) => l.recentAgendaOpenCta,
      ),
      style: CrewButtonStyle.secondary,
      intent: const RecentAgendaOpenRequested(),
    );
    final connectAction = RecentAgendaActionUiModel(
      label: ResourceTextUiModel<HomeLocalizations>(
        (l) => l.recentAgendaConnectCta,
      ),
      style: CrewButtonStyle.secondary,
      intent: const RecentAgendaConnectRequested(),
    );
    final retryAction = RecentAgendaActionUiModel(
      label: ResourceTextUiModel<HomeLocalizations>((l) => l.studioRetry),
      style: CrewButtonStyle.text,
      intent: const RecentAgendaRetryRequested(),
    );

    final event = nextEvent;
    return switch (status) {
      RecentAgendaStatus.loading => RecentAgendaUiModel(
        label: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaLabelToday,
        ),
        message: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaLoading,
        ),
        actions: [openAction],
      ),
      RecentAgendaStatus.disconnected => RecentAgendaUiModel(
        label: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaLabelToday,
        ),
        title: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaDisconnectedTitle,
        ),
        message: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaDisconnectedBody,
        ),
        actions: [connectAction],
      ),
      RecentAgendaStatus.error => RecentAgendaUiModel(
        label: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaLabelToday,
        ),
        title: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaErrorTitle,
        ),
        message: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaErrorBody,
        ),
        actions: [retryAction, openAction],
      ),
      RecentAgendaStatus.connected when event == null => RecentAgendaUiModel(
        label: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaLabelToday,
        ),
        title: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaNoEventsTitle,
        ),
        message: ResourceTextUiModel<HomeLocalizations>(
          (l) => l.recentAgendaNoEventsBody,
        ),
        actions: [openAction],
      ),
      RecentAgendaStatus.connected => _connectedEventUi(event!, openAction),
    };
  }

  RecentAgendaUiModel _connectedEventUi(
    CalendarEvent event,
    RecentAgendaActionUiModel openAction,
  ) {
    final start = event.start;
    final dateLabel =
        '${start.day.toString().padLeft(2, '0')}/'
        '${start.month.toString().padLeft(2, '0')}/${start.year}';
    final title = event.isAllDay
        ? event.title
        : '${_hm(event.start)} · ${event.title}';
    final location = event.location?.trim() ?? '';
    final subtitle = event.isAllDay
        ? location
        : '${_hm(event.start)} – ${_hm(event.end)}'
              '${location.isEmpty ? '' : ' · $location'}';
    final calendar = event.calendarName?.trim() ?? '';
    final sourceLabel = calendar.isEmpty
        ? 'Google Calendar'
        : 'Google Calendar · $calendar';

    return RecentAgendaUiModel(
      label: ResourceTextUiModel<HomeLocalizations>(
        (l) => l.recentAgendaLabelNext,
      ),
      dateLabel: dateLabel,
      title: PlainTextUiModel(title),
      message: PlainTextUiModel(subtitle),
      sourceLabel: sourceLabel,
      actions: [openAction],
    );
  }

  static String _hm(DateTime dt) =>
      '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
}

sealed class RecentTeamUiModel {
  const RecentTeamUiModel();
}

class RecentTeamEmptyUiModel extends RecentTeamUiModel {
  const RecentTeamEmptyUiModel();
}

class RecentTeamStateUiModel extends RecentTeamUiModel {
  const RecentTeamStateUiModel({
    required this.kind,
    required this.message,
    this.retryLabel,
  });

  final CrewStateKind kind;
  final ResourceTextUiModel<HomeLocalizations> message;
  final ResourceTextUiModel<HomeLocalizations>? retryLabel;
}

class RecentAgentItem {
  const RecentAgentItem({
    required this.role,
    required this.name,
    required this.initial,
  });

  final CrewRole role;
  final String name;
  final String initial;

  String get id => role.name;
}

class RecentTeamLoadedUiModel extends RecentTeamUiModel {
  const RecentTeamLoadedUiModel(this.agents);

  final List<RecentAgentItem> agents;
}

extension RecentTeamUiMapper on RecentTeamState {
  RecentTeamUiModel get teamUi => switch (status) {
    RecentSectionStatus.empty => const RecentTeamEmptyUiModel(),
    RecentSectionStatus.loading => RecentTeamStateUiModel(
      kind: CrewStateKind.loading,
      message: ResourceTextUiModel<HomeLocalizations>((l) => l.recentTeamLoading),
    ),
    RecentSectionStatus.error => RecentTeamStateUiModel(
      kind: CrewStateKind.error,
      message: ResourceTextUiModel<HomeLocalizations>((l) => l.recentTeamError),
      retryLabel: ResourceTextUiModel<HomeLocalizations>((l) => l.studioRetry),
    ),
    RecentSectionStatus.loaded => RecentTeamLoadedUiModel([
      for (final m in members)
        RecentAgentItem(
          role: m.role,
          name: m.name,
          initial: _initials(m.name),
        ),
    ]),
  };

  static String _initials(String name) {
    final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    if (words.isEmpty) return '?';
    if (words.length == 1) {
      final w = words.first;
      return w.substring(0, w.length < 2 ? w.length : 2).toUpperCase();
    }
    return words.take(2).map((w) => w[0]).join().toUpperCase();
  }
}

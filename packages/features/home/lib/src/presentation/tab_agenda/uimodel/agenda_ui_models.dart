import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';

import '../../../../l10n/home_localizations.dart';

class AgendaEventUiModel {
  const AgendaEventUiModel({
    required this.id,
    required this.timeLabel,
    required this.title,
    required this.subtitle,
  });

  final String id;
  final TextUiModel timeLabel;
  final String title;
  final String subtitle;
}

class AgendaDayGroupUiModel {
  const AgendaDayGroupUiModel({
    required this.dateLabel,
    required this.events,
  });

  final TextUiModel dateLabel;
  final List<AgendaEventUiModel> events;
}

/// Groups and formats [CalendarEvent]s by local calendar day for the UI.
extension AgendaUiMapper on List<CalendarEvent> {
  List<AgendaDayGroupUiModel> toDayGroups({DateTime? now}) {
    if (isEmpty) return const [];
    final reference = now ?? DateTime.now();
    final today = DateTime(reference.year, reference.month, reference.day);
    final tomorrow = today.add(const Duration(days: 1));

    final grouped = <DateTime, List<AgendaEventUiModel>>{};
    for (final event in this) {
      final day = DateTime(event.start.year, event.start.month, event.start.day);
      grouped.putIfAbsent(day, () => []).add(_toEventUi(event));
    }

    return [
      for (final entry in grouped.entries)
        AgendaDayGroupUiModel(
          dateLabel: _dayLabel(entry.key, today: today, tomorrow: tomorrow),
          events: entry.value,
        ),
    ];
  }

  static TextUiModel _dayLabel(
    DateTime day, {
    required DateTime today,
    required DateTime tomorrow,
  }) {
    if (day == today) {
      return ResourceTextUiModel<HomeLocalizations>((l) => l.agendaToday);
    }
    if (day == tomorrow) {
      return ResourceTextUiModel<HomeLocalizations>((l) => l.agendaTomorrow);
    }
    return PlainTextUiModel(
      '${day.day.toString().padLeft(2, '0')}/'
      '${day.month.toString().padLeft(2, '0')}/${day.year}',
    );
  }

  static AgendaEventUiModel _toEventUi(CalendarEvent event) {
    final timeLabel = event.isAllDay
        ? ResourceTextUiModel<HomeLocalizations>((l) => l.agendaAllDay)
        : PlainTextUiModel('${_hm(event.start)} – ${_hm(event.end)}');
    final location = event.location?.trim() ?? '';
    final calendar = event.calendarName?.trim() ?? '';
    final subtitleParts = [
      if (location.isNotEmpty) location,
      if (calendar.isNotEmpty) calendar,
    ];

    return AgendaEventUiModel(
      id: event.id,
      timeLabel: timeLabel,
      title: event.title,
      subtitle: subtitleParts.join(' · '),
    );
  }

  static String _hm(DateTime dt) =>
      '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
}

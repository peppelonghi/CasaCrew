// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_event_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CalendarEventsResponseDto _$CalendarEventsResponseDtoFromJson(
  Map<String, dynamic> json,
) => CalendarEventsResponseDto(
  summary: json['summary'] as String?,
  nextPageToken: json['nextPageToken'] as String?,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => CalendarEventDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

CalendarEventDto _$CalendarEventDtoFromJson(Map<String, dynamic> json) =>
    CalendarEventDto(
      id: json['id'] as String?,
      summary: json['summary'] as String?,
      location: json['location'] as String?,
      start: json['start'] == null
          ? null
          : CalendarEventTimeDto.fromJson(
              json['start'] as Map<String, dynamic>,
            ),
      end: json['end'] == null
          ? null
          : CalendarEventTimeDto.fromJson(json['end'] as Map<String, dynamic>),
    );

CalendarEventTimeDto _$CalendarEventTimeDtoFromJson(
  Map<String, dynamic> json,
) => CalendarEventTimeDto(
  dateTime: json['dateTime'] as String?,
  date: json['date'] as String?,
);

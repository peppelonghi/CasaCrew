import 'package:json_annotation/json_annotation.dart';

part 'calendar_event_dto.g.dart';

@JsonSerializable(createToJson: false)
class CalendarEventsResponseDto {
  const CalendarEventsResponseDto({
    this.summary,
    this.nextPageToken,
    this.items = const [],
  });

  final String? summary;
  final String? nextPageToken;
  final List<CalendarEventDto> items;

  factory CalendarEventsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CalendarEventsResponseDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class CalendarEventDto {
  const CalendarEventDto({
    this.id,
    this.summary,
    this.location,
    this.start,
    this.end,
  });

  final String? id;
  final String? summary;
  final String? location;
  final CalendarEventTimeDto? start;
  final CalendarEventTimeDto? end;

  factory CalendarEventDto.fromJson(Map<String, dynamic> json) =>
      _$CalendarEventDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class CalendarEventTimeDto {
  const CalendarEventTimeDto({this.dateTime, this.date});

  final String? dateTime;
  final String? date;

  factory CalendarEventTimeDto.fromJson(Map<String, dynamic> json) =>
      _$CalendarEventTimeDtoFromJson(json);
}

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../domain/entities/calendar_event_entity.dart';

part 'calendar_event_model.g.dart';

@HiveType(typeId: 2)
class CalendarEventModel extends CalendarEventEntity {
  @HiveField(0)
  final String modelId;

  @HiveField(1)
  final String modelTitle;

  @HiveField(2)
  final int modelStartTime;

  @HiveField(3)
  final int modelEndTime;

  @HiveField(4)
  final int modelColor;

  CalendarEventModel({
    required this.modelId,
    required this.modelTitle,
    required this.modelStartTime,
    required this.modelEndTime,
    required this.modelColor,
  }) : super(
          id: modelId,
          title: modelTitle,
          startTime: DateTime.fromMillisecondsSinceEpoch(modelStartTime),
          endTime: DateTime.fromMillisecondsSinceEpoch(modelEndTime),
          color: Color(modelColor),
        );

  factory CalendarEventModel.fromEntity(CalendarEventEntity entity) {
    return CalendarEventModel(
      modelId: entity.id,
      modelTitle: entity.title,
      modelStartTime: entity.startTime.millisecondsSinceEpoch,
      modelEndTime: entity.endTime.millisecondsSinceEpoch,
      modelColor: entity.color.value,
    );
  }
}


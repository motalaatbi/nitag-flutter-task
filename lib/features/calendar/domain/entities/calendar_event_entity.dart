import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CalendarEventEntity extends Equatable {
  final String id;
  final String title;
  final DateTime startTime;
  final DateTime endTime;
  final Color color;

  const CalendarEventEntity({
    required this.id,
    required this.title,
    required this.startTime,
    required this.endTime,
    required this.color,
  });

  @override
  List<Object> get props => [id, title, startTime, endTime, color];
}


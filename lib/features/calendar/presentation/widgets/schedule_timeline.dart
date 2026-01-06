import 'package:flutter/material.dart';

import '../../../../core/helpers/date_time_helper.dart';
import '../../../../core/theme/assets.gen.dart';
import '../../../../core/theme/colors_manager.dart';
import '../../../../core/theme/text_manager.dart';
import '../../domain/entities/calendar_event_entity.dart';

class ScheduleTimeline extends StatelessWidget {
  final List<CalendarEventEntity> events;

  const ScheduleTimeline({super.key, required this.events});

  static const int _startHour = 0;
  static const int _endHour = 23;

  @override
  Widget build(BuildContext context) {
    final Map<int, List<CalendarEventEntity>> groupedEvents = {};
    for (final event in events) {
      final hour = event.startTime.hour;
      groupedEvents.putIfAbsent(hour, () => []).add(event);
    }

    final timeSlots = List.generate(
      _endHour - _startHour + 1,
      (index) => _startHour + index,
    );

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: timeSlots.length,
      itemBuilder: (context, index) {
        final hour = timeSlots[index];
        final slotEvents = groupedEvents[hour] ?? [];

        return _ScheduleTimelineRow(
          timeLabel: DateTimeHelper.formatTime24Hour(hour),
          events: slotEvents,
          colorSeed: index,
        );
      },
    );
  }
}

class _ScheduleTimelineRow extends StatelessWidget {
  final String timeLabel;
  final List<CalendarEventEntity> events;
  final int colorSeed;

  const _ScheduleTimelineRow({
    required this.timeLabel,
    required this.events,
    required this.colorSeed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 56,
                child: Text(
                  timeLabel,
                  style: TextManager.withColor(
                    TextManager.labelSmall,
                    ColorsManager.grey,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Divider(
                  color: ColorsManager.greyLight,
                  thickness: 1,
                ),
              ),
            ],
          ),
          if (events.isNotEmpty)
            Column(
              children: List.generate(events.length, (index) {
                final event = events[index];
                return Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(
                    children: [
                      const SizedBox(width: 56 + 8),
                      Expanded(
                        child: _ScheduleCard(
                          event: event,
                          colorIndex: colorSeed + index,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final CalendarEventEntity event;
  final int colorIndex;

  const _ScheduleCard({
    required this.event,
    required this.colorIndex,
  });

  Color get _cardColor {
    final colors = [
      ColorsManager.blue.withOpacity(0.1),
      ColorsManager.green.withOpacity(0.1),
      ColorsManager.red.withOpacity(0.1),
    ];
    return colors[colorIndex % colors.length];
  }

  Color get _accentColor {
    final colors = [
      ColorsManager.blue,
      ColorsManager.green,
      ColorsManager.red,
    ];
    return colors[colorIndex % colors.length];
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 72,
            decoration: BoxDecoration(
              color: _accentColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: TextManager.withWeight(
                      TextManager.bodyMedium,
                      FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: ColorsManager.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Assets.icons.clock.svg(
                            width: 14,
                            height: 14,
                            color: ColorsManager.grey,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        DateTimeHelper.formatTimeRange(event.startTime, event.endTime),
                        style: TextManager.withColor(
                          TextManager.labelSmall,
                          ColorsManager.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}



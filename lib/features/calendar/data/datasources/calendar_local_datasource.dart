import 'package:hive/hive.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/utils/result.dart';
import '../models/calendar_event_model.dart';

abstract class CalendarLocalDataSource {
  Future<Result<List<CalendarEventModel>>> getEvents(DateTime date);
  Future<Result<CalendarEventModel>> createEvent(CalendarEventModel event);
}

class CalendarLocalDataSourceImpl implements CalendarLocalDataSource {
  final Box<CalendarEventModel> _box;

  CalendarLocalDataSourceImpl(this._box);

  @override
  Future<Result<List<CalendarEventModel>>> getEvents(DateTime date) async {
    try {
      final allEvents = _box.values.toList();
      AppLogger.debug('CalendarLocalDataSource: Total events in box: ${allEvents.length}');
      AppLogger.debug('CalendarLocalDataSource: Filtering events for date: ${date.toString()}');
      
      final filteredEvents = allEvents.where((event) {
        final matches = event.startTime.year == date.year &&
            event.startTime.month == date.month &&
            event.startTime.day == date.day;
        if (matches) {
          AppLogger.debug('CalendarLocalDataSource: Found matching event: ${event.title} at ${event.startTime.toString()}');
        }
        return matches;
      }).toList();
      
      AppLogger.debug('CalendarLocalDataSource: Found ${filteredEvents.length} events for date ${date.toString()}');
      return Success(filteredEvents);
    } catch (e) {
      AppLogger.error('CalendarLocalDataSource: Error getting events', e);
      return Error(CacheFailure('Failed to get events: $e'));
    }
  }

  @override
  Future<Result<CalendarEventModel>> createEvent(
      CalendarEventModel event) async {
    try {
      await _box.put(event.modelId, event);
      return Success(event);
    } catch (e) {
      AppLogger.error('CalendarLocalDataSource: Error creating event', e);
      return Error(CacheFailure('Failed to create event: $e'));
    }
  }
}


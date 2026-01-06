import '../../../../core/utils/result.dart';
import '../entities/calendar_event_entity.dart';

abstract class CalendarRepository {
  Future<Result<List<CalendarEventEntity>>> getEvents(DateTime date);
  Future<Result<CalendarEventEntity>> createEvent(CalendarEventEntity event);
}


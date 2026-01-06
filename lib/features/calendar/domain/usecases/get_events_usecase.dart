import '../../../../core/utils/result.dart';
import '../entities/calendar_event_entity.dart';
import '../repositories/calendar_repository.dart';

class GetEventsUseCase {
  final CalendarRepository _repository;

  GetEventsUseCase(this._repository);

  Future<Result<List<CalendarEventEntity>>> call(DateTime date) {
    return _repository.getEvents(date);
  }
}


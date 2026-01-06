import '../../../../core/utils/result.dart';
import '../entities/calendar_event_entity.dart';
import '../repositories/calendar_repository.dart';

class CreateEventUseCase {
  final CalendarRepository _repository;

  CreateEventUseCase(this._repository);

  Future<Result<CalendarEventEntity>> call(CalendarEventEntity event) {
    return _repository.createEvent(event);
  }
}


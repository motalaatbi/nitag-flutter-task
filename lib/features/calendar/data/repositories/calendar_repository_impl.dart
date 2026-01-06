import '../../../../core/utils/result.dart';
import '../../domain/entities/calendar_event_entity.dart';
import '../../domain/repositories/calendar_repository.dart';
import '../datasources/calendar_local_datasource.dart';
import '../models/calendar_event_model.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  final CalendarLocalDataSource _localDataSource;

  CalendarRepositoryImpl(this._localDataSource);

  @override
  Future<Result<List<CalendarEventEntity>>> getEvents(DateTime date) async {
    final result = await _localDataSource.getEvents(date);
    if (result is Success<List<CalendarEventModel>>) {
      return Success(result.data.map((e) => e as CalendarEventEntity).toList());
    } else {
      return Error((result as Error<List<CalendarEventModel>>).failure);
    }
  }

  @override
  Future<Result<CalendarEventEntity>> createEvent(
    CalendarEventEntity event,
  ) async {
    final model = CalendarEventModel.fromEntity(event);
    final result = await _localDataSource.createEvent(model);
    if (result is Success<CalendarEventModel>) {
      return Success(result.data as CalendarEventEntity);
    } else {
      return Error((result as Error<CalendarEventModel>).failure);
    }
  }
}

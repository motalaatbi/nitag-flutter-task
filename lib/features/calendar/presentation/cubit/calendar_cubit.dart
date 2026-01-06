import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/logger.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/calendar_event_entity.dart';
import '../../domain/usecases/create_event_usecase.dart';
import '../../domain/usecases/get_events_usecase.dart';

part 'calendar_state.dart';

class CalendarCubit extends Cubit<CalendarState> {
  final GetEventsUseCase _getEventsUseCase;
  final CreateEventUseCase _createEventUseCase;

  CalendarCubit({
    required GetEventsUseCase getEventsUseCase,
    required CreateEventUseCase createEventUseCase,
  })  : _getEventsUseCase = getEventsUseCase,
        _createEventUseCase = createEventUseCase,
        super(CalendarInitial()) {
    AppLogger.debug('CalendarCubit initialized');
  }

  Future<void> loadEvents(DateTime date) async {
    emit(CalendarLoading());
    final result = await _getEventsUseCase(date);
    if (result is Success<List<CalendarEventEntity>>) {
      emit(CalendarLoaded(result.data));
    } else {
      final errorMessage =
          (result as Error<List<CalendarEventEntity>>).failure.message;
      AppLogger.error('CalendarCubit: Failed to load events - $errorMessage');
      emit(CalendarError(errorMessage));
    }
  }

  Future<void> createEvent(CalendarEventEntity event) async {
    final result = await _createEventUseCase(event);
    if (result is Success<CalendarEventEntity>) {

    } else {
      final errorMessage =
          (result as Error<CalendarEventEntity>).failure.message;
      AppLogger.error('CalendarCubit: Failed to create event - $errorMessage');
      emit(CalendarError(errorMessage));
    }
  }
}


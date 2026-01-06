import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'calendar_date_state.dart';

class CalendarDateCubit extends Cubit<CalendarDateState> {
  CalendarDateCubit() : super(CalendarDateInitial(DateTime.now()));

  void changeDate(DateTime date) {
    emit(CalendarDateChanged(date));
  }
}


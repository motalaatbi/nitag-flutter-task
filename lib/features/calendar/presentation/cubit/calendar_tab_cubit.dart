import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'calendar_tab_state.dart';

class CalendarTabCubit extends Cubit<CalendarTabState> {
  CalendarTabCubit() : super(const CalendarTabInitial(0));

  void changeTab(int index) {
    emit(CalendarTabChanged(index));
  }
}


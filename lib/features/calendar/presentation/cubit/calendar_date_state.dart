part of 'calendar_date_cubit.dart';

abstract class CalendarDateState extends Equatable {
  final DateTime selectedDate;

  const CalendarDateState(this.selectedDate);

  @override
  List<Object> get props => [selectedDate];
}

class CalendarDateInitial extends CalendarDateState {
  const CalendarDateInitial(super.selectedDate);
}

class CalendarDateChanged extends CalendarDateState {
  const CalendarDateChanged(super.selectedDate);
}


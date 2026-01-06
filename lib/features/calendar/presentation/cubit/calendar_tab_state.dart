part of 'calendar_tab_cubit.dart';

abstract class CalendarTabState extends Equatable {
  final int tabIndex;

  const CalendarTabState(this.tabIndex);

  @override
  List<Object> get props => [tabIndex];
}

class CalendarTabInitial extends CalendarTabState {
  const CalendarTabInitial(super.tabIndex);
}

class CalendarTabChanged extends CalendarTabState {
  const CalendarTabChanged(super.tabIndex);
}


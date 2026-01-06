import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/shared_widgets/base/base_widget.dart';
import '../../../home/presentation/cubit/home_cubit.dart';
import '../../../home/presentation/widgets/app_bar_custom.dart';
import '../../../tasks/presentation/cubit/task_cubit.dart';
import '../cubit/calendar_cubit.dart';
import '../cubit/calendar_date_cubit.dart';
import '../cubit/calendar_tab_cubit.dart';
import '../widgets/calendar_tab_view.dart';
import '../widgets/date_picker_widget.dart';
import '../widgets/date_selector.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadEvents(BuildContext context, DateTime date) {
    context.read<CalendarCubit>().loadEvents(date);
    context.read<TaskCubit>().loadTasks(date);
    context.read<HomeCubit>().loadProjects();
  }

  void _onDateChanged(BuildContext context, DateTime date) {
    context.read<CalendarDateCubit>().changeDate(date);
    _loadEvents(context, date);
  }

  void _showDatePicker(BuildContext context) {
    final selectedDate = context.read<CalendarDateCubit>().state.selectedDate;
    showDialog(
      context: context,
      builder: (dialogContext) => DatePickerWidget(
        selectedDate: selectedDate,
        onDateSelected: (date) {
          _onDateChanged(context, date);
          Navigator.of(dialogContext).pop();
        },
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CalendarDateCubit>(
          create: (_) => CalendarDateCubit(),
        ),
        BlocProvider<CalendarTabCubit>(
          create: (_) => CalendarTabCubit(),
        ),
      ],
      child: BlocListener<CalendarDateCubit, CalendarDateState>(
        listener: (context, dateState) {
          _loadEvents(context, dateState.selectedDate);
        },
        child: BlocBuilder<CalendarDateCubit, CalendarDateState>(
          builder: (context, dateState) {
            final selectedDate = dateState.selectedDate;

            return BaseWidget(
              initFunction: () {
                context.read<HomeCubit>().loadProjects();
                _loadEvents(context, selectedDate);
              },
              appBar: const AppBarCustom(title: 'Calendar'),
              body: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: DateSelector(
                      selectedDate: selectedDate,
                      onDateChanged: (date) => _onDateChanged(context, date),
                      onDatePickerTap: () => _showDatePicker(context),
                    ),
                  ),
                  Expanded(
                    child: CalendarTabView(tabController: _tabController),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}


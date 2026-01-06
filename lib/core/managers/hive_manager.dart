import 'package:hive_flutter/hive_flutter.dart';

import '../../features/calendar/data/models/calendar_event_model.dart';
import '../../features/projects/data/models/project_model.dart';
import '../../features/tasks/data/models/task_model.dart';
import '../constants/app_constants.dart';
import '../utils/logger.dart';

class HiveManager {
  static Box<ProjectModel>? _projectBox;
  static Box<TaskModel>? _taskBox;
  static Box<CalendarEventModel>? _calendarBox;

  static Future<void> init() async {
    try {
      await Hive.initFlutter();
      Hive.registerAdapter(ProjectModelAdapter());
      Hive.registerAdapter(TaskModelAdapter());
      Hive.registerAdapter(CalendarEventModelAdapter());
      _projectBox = await Hive.openBox<ProjectModel>(AppConstants.boxProjects);

      _taskBox = await Hive.openBox<TaskModel>(AppConstants.boxTasks);

      _calendarBox = await Hive.openBox<CalendarEventModel>(AppConstants.boxCalendarEvents);
    } catch (e, stackTrace) {
      AppLogger.fatal('Failed to initialize Hive', e, stackTrace);
      rethrow;
    }
  }

  static Box<ProjectModel> get projectBox {
    if (_projectBox == null) {
      throw Exception('HiveManager not initialized. Call init() first.');
    }
    return _projectBox!;
  }

  static Box<TaskModel> get taskBox {
    if (_taskBox == null) {
      throw Exception('HiveManager not initialized. Call init() first.');
    }
    return _taskBox!;
  }

  static Box<CalendarEventModel> get calendarBox {
    if (_calendarBox == null) {
      throw Exception('HiveManager not initialized. Call init() first.');
    }
    return _calendarBox!;
  }
}

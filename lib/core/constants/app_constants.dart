class AppConstants {
  AppConstants._();

  // SharedPreferences Keys
  static const String keyUserId = 'user_id';
  static const String keyEmail = 'email';
  static const String keyIsLoggedIn = 'is_logged_in';

  // Hive Box Names
  static const String boxProjects = 'projects';
  static const String boxTasks = 'tasks';
  static const String boxCalendarEvents = 'calendar_events';

  // Routes
  static const String routeSplash = '/';
  static const String routeLogin = '/login';
  static const String routeRegister = '/register';
  static const String routeHome = '/home';
  static const String routeCalendar = '/calendar';
  static const String routeTasks = '/tasks';
  static const String routeTaskDetails = '/task-details';
  static const String routeProjectDetails = '/project-details';
}


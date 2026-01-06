class DateTimeHelper {
  static const List<String> _days = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun'
  ];

  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];

  static const List<String> _fullMonths = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];

  static String formatDueDate(DateTime date) {
    final dayName = _days[date.weekday - 1];
    final monthName = _months[date.month - 1];
    return '$dayName, ${date.day} $monthName ${date.year}';
  }

  static String formatDateShort(DateTime date) {
    final monthName = _months[date.month - 1];
    return '${date.day} $monthName ${date.year}';
  }

  static String formatDateWithSlash(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  static String formatTime12Hour(DateTime time) {
    var hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    hour = hour % 12;
    if (hour == 0) {
      hour = 12;
    }
    final hourStr = hour.toString().padLeft(2, '0');
    return '$hourStr:$minute $period';
  }

  static String formatTime24Hour(int hour) {
    final h = hour.toString().padLeft(2, '0');
    return '$h.00';
  }

  static String formatTimeRange(DateTime start, DateTime end) {
    final startFormatted = formatTime12Hour(start);
    final endFormatted = formatTime12Hour(end);
    return '$startFormatted - $endFormatted';
  }

  static String getMonthName(int month) {
    if (month >= 1 && month <= 12) {
      return _fullMonths[month - 1];
    }
    return '';
  }

  static String getMonthNameShort(int month) {
    if (month >= 1 && month <= 12) {
      return _months[month - 1].substring(0, 3);
    }
    return '';
  }

  static DateTime combineDateAndTime(DateTime date, int hour, int minute) {
    return DateTime(
      date.year,
      date.month,
      date.day,
      hour,
      minute,
    );
  }

  static DateTime normalizeToDate(DateTime dateTime) {
    return DateTime(
      dateTime.year,
      dateTime.month,
      dateTime.day,
    );
  }
}


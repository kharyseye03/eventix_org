import '../../core/constants/constants.dart';

/// « 28 juin ».
String formatDayMonth(DateTime date) =>
    '${date.day} ${AppStrings.months[date.month - 1]}';

/// « 18 déc. 2026 ».
String formatShortDate(DateTime date) =>
    '${date.day} ${AppStrings.monthsShort[date.month - 1]} ${date.year}';

/// « 20:30 ».
String formatTime(DateTime date) => formatHourMinute(date.hour, date.minute);

/// (20, 5) → « 20:05 ».
String formatHourMinute(int hour, int minute) =>
    '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

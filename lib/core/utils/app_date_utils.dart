import '../constants/app_constants.dart';

class AppDate {
  AppDate._();

  static String fromMinutes(int minutes) {
    final h = (minutes ~/ 60) % 24;
    final m = minutes % 60;
    return '${_two(h)}:${_two(m)}';
  }

  static String fromTime(DateTime t) => '${_two(t.hour)}:${_two(t.minute)}';

  static String dayPart(int minutes) {
    final h = minutes ~/ 60;
    if (h < 5) return 'Tun';
    if (h < 12) return 'Ertalab';
    if (h < 17) return 'Kunduzi';
    if (h < 21) return 'Kechqurun';
    return 'Tun';
  }

  static String greeting(int hour) {
    if (hour < 5) return 'Xayrli tun';
    if (hour < 12) return 'Xayrli tong';
    if (hour < 17) return 'Xayrli kun';
    if (hour < 21) return 'Xayrli kech';
    return 'Xayrli tun';
  }

  static String weekdayShort(DateTime d) =>
      AppConstants.weekdayShort[d.weekday - 1];

  static String weekdayFull(DateTime d) =>
      AppConstants.weekdayFull[d.weekday - 1];

  static String monthFull(DateTime d) => AppConstants.monthsFull[d.month - 1];

  static String headerDate(DateTime d) =>
      '${d.day} ${monthFull(d)} · ${weekdayFull(d)}';

  static String dayMonth(DateTime d) => '${d.day} ${monthFull(d)}';

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static bool isToday(DateTime d) => isSameDay(d, DateTime.now());

  static String relative(DateTime target) {
    final now = DateTime.now();
    final diff = target.difference(now).inMinutes;
    if (diff.abs() < 1) return 'Hozir';
    if (diff > 0) {
      if (diff < 60) return '$diff daqiqadan keyin';
      final h = diff ~/ 60;
      final m = diff % 60;
      return m == 0 ? '$h soatdan keyin' : '$h soat $m daq keyin';
    } else {
      final ago = -diff;
      if (ago < 60) return '$ago daqiqa oldin';
      final h = ago ~/ 60;
      return '$h soat oldin';
    }
  }

  static String _two(int v) => v.toString().padLeft(2, '0');
}

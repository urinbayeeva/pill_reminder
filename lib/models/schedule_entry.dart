import 'pill.dart';

enum SlotStatus { taken, skipped, missed, next, upcoming }

class ScheduleEntry {
  ScheduleEntry({
    required this.pill,
    required this.scheduledAt,
    required this.minutes,
    required this.status,
  });

  final Pill pill;
  final DateTime scheduledAt;
  final int minutes;
  SlotStatus status;

  String get pillId => pill.id;

  bool get isDone => status == SlotStatus.taken;
  bool get isActionable =>
      status == SlotStatus.next ||
      status == SlotStatus.missed ||
      status == SlotStatus.upcoming;
}

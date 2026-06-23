import '../core/utils/app_date_utils.dart';
import '../models/pill.dart';
import '../models/pill_log.dart';
import '../models/schedule_entry.dart';

class ScheduleService {
  List<ScheduleEntry> buildDaySchedule({
    required List<Pill> pills,
    required List<PillLog> logs,
    required DateTime date,
  }) {
    final now = DateTime.now();
    final logByKey = {for (final l in logs) l.key: l};
    final entries = <ScheduleEntry>[];

    for (final pill in pills) {
      if (!pill.isActive) continue;
      if (!pill.isScheduledForDate(date)) continue;

      for (final m in pill.scheduledMinutes) {
        final at = DateTime(date.year, date.month, date.day, m ~/ 60, m % 60);
        final log = logByKey[PillLog.slotKey(pill.id, at)];

        SlotStatus status;
        if (log != null) {
          status = switch (log.status) {
            LogStatus.taken => SlotStatus.taken,
            LogStatus.skipped => SlotStatus.skipped,
            LogStatus.missed => SlotStatus.missed,
          };
        } else {
          status = at.isBefore(now) ? SlotStatus.missed : SlotStatus.upcoming;
        }

        entries.add(
          ScheduleEntry(
            pill: pill,
            scheduledAt: at,
            minutes: m,
            status: status,
          ),
        );
      }
    }

    entries.sort((a, b) => a.minutes.compareTo(b.minutes));

    if (AppDate.isToday(date)) {
      for (final e in entries) {
        if (e.status == SlotStatus.upcoming) {
          e.status = SlotStatus.next;
          break;
        }
      }
    }

    return entries;
  }

  ScheduleEntry? nextActionable(List<ScheduleEntry> entries) {
    for (final e in entries) {
      if (e.status == SlotStatus.next) return e;
    }
    for (final e in entries) {
      if (e.status == SlotStatus.missed) return e;
    }
    return null;
  }
}

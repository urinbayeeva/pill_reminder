import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/pill_log.dart';
import '../models/schedule_entry.dart';
import 'pill_provider.dart';
import 'service_providers.dart';

class SelectedDateNotifier extends Notifier<DateTime> {
  @override
  DateTime build() {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  void select(DateTime date) =>
      state = DateTime(date.year, date.month, date.day);
}

final selectedDateProvider = NotifierProvider<SelectedDateNotifier, DateTime>(
  SelectedDateNotifier.new,
);

final todayScheduleProvider = Provider<List<ScheduleEntry>>((ref) {
  ref.watch(logRevisionProvider);
  final pills = ref.watch(pillsProvider);
  final svc = ref.watch(scheduleServiceProvider);
  final hive = ref.watch(hiveServiceProvider);
  final today = DateTime.now();
  return svc.buildDaySchedule(
    pills: pills,
    logs: hive.getLogsForDate(today),
    date: today,
  );
});

final selectedDateScheduleProvider = Provider<List<ScheduleEntry>>((ref) {
  ref.watch(logRevisionProvider);
  final date = ref.watch(selectedDateProvider);
  final pills = ref.watch(pillsProvider);
  final svc = ref.watch(scheduleServiceProvider);
  final hive = ref.watch(hiveServiceProvider);
  return svc.buildDaySchedule(
    pills: pills,
    logs: hive.getLogsForDate(date),
    date: date,
  );
});

final nextEntryProvider = Provider<ScheduleEntry?>((ref) {
  final entries = ref.watch(todayScheduleProvider);
  final svc = ref.watch(scheduleServiceProvider);
  return svc.nextActionable(entries);
});

class ScheduleActions {
  ScheduleActions(this.ref);
  final Ref ref;

  Future<void> _setStatus(
    String pillId,
    DateTime scheduledAt,
    LogStatus status,
  ) async {
    final hive = ref.read(hiveServiceProvider);
    final existing = hive.findLog(pillId, scheduledAt);
    if (existing != null) await hive.deleteLog(existing.id);
    await hive.saveLog(
      PillLog(
        pillId: pillId,
        scheduledAt: scheduledAt,
        takenAt: status == LogStatus.taken ? DateTime.now() : null,
        status: status,
      ),
    );
    ref.read(logRevisionProvider.notifier).bump();
  }

  Future<void> markTaken(String pillId, DateTime at) =>
      _setStatus(pillId, at, LogStatus.taken);

  Future<void> markSkipped(String pillId, DateTime at) =>
      _setStatus(pillId, at, LogStatus.skipped);

  Future<void> clear(String pillId, DateTime at) async {
    final hive = ref.read(hiveServiceProvider);
    final existing = hive.findLog(pillId, at);
    if (existing != null) {
      await hive.deleteLog(existing.id);
      ref.read(logRevisionProvider.notifier).bump();
    }
  }
}

final scheduleActionsProvider = Provider<ScheduleActions>(
  (ref) => ScheduleActions(ref),
);

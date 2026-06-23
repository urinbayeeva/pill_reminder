import 'package:hive_flutter/hive_flutter.dart';

import '../core/constants/app_constants.dart';
import '../models/pill.dart';
import '../models/pill_log.dart';
import '../models/reminder_settings.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(PillAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(PillLogAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(LogStatusAdapter());
    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(ReminderSettingsAdapter());
    }

    await Hive.openBox<Pill>(AppConstants.pillsBox);
    await Hive.openBox<PillLog>(AppConstants.logsBox);
    await Hive.openBox<ReminderSettings>(AppConstants.settingsBox);
  }

  Box<Pill> get _pills => Hive.box<Pill>(AppConstants.pillsBox);
  Box<PillLog> get _logs => Hive.box<PillLog>(AppConstants.logsBox);
  Box<ReminderSettings> get _settings =>
      Hive.box<ReminderSettings>(AppConstants.settingsBox);

  List<Pill> getAllPills() {
    final list = _pills.values.toList();
    list.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return list;
  }

  Future<void> savePill(Pill pill) => _pills.put(pill.id, pill);

  Future<void> deletePill(String id) => _pills.delete(id);

  Pill? getPill(String id) => _pills.get(id);

  List<PillLog> getAllLogs() => _logs.values.toList();

  List<PillLog> getLogsForDate(DateTime date) {
    return _logs.values
        .where(
          (l) =>
              l.scheduledAt.year == date.year &&
              l.scheduledAt.month == date.month &&
              l.scheduledAt.day == date.day,
        )
        .toList();
  }

  Future<void> saveLog(PillLog log) => _logs.put(log.id, log);

  PillLog? findLog(String pillId, DateTime scheduledAt) {
    final key = PillLog.slotKey(pillId, scheduledAt);
    for (final l in _logs.values) {
      if (l.key == key) return l;
    }
    return null;
  }

  Future<void> deleteLog(String id) => _logs.delete(id);

  Future<void> deleteLogsForPill(String pillId) async {
    final keys = _logs.values
        .where((l) => l.pillId == pillId)
        .map((l) => l.id)
        .toList();
    await _logs.deleteAll(keys);
  }

  int get totalTakenCount => _logs.values.where((l) => l.isTaken).length;

  ReminderSettings getSettings() =>
      _settings.get(AppConstants.settingsKey) ?? ReminderSettings.defaults();

  Future<void> saveSettings(ReminderSettings s) =>
      _settings.put(AppConstants.settingsKey, s);
}

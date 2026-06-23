import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/reminder_settings.dart';
import 'pill_provider.dart';
import 'service_providers.dart';

class ReminderSettingsNotifier extends Notifier<ReminderSettings> {
  @override
  ReminderSettings build() => ref.read(hiveServiceProvider).getSettings();

  Future<void> _save(ReminderSettings next, {bool reschedule = true}) async {
    final hive = ref.read(hiveServiceProvider);
    await hive.saveSettings(next);
    state = next;
    if (reschedule) {
      final pills = ref.read(pillsProvider);
      await ref.read(notificationServiceProvider).rescheduleAll(pills, next);
    }
  }

  Future<void> setPush(bool v) => _save(state.copyWith(pushEnabled: v));

  Future<void> setSound(bool v) =>
      _save(state.copyWith(soundEnabled: v), reschedule: false);

  Future<void> setVibration(bool v) =>
      _save(state.copyWith(vibrationEnabled: v), reschedule: false);

  Future<void> toggleMinutesBefore(int minutes) {
    final list = [...state.minutesBefore];
    if (list.contains(minutes)) {
      list.remove(minutes);
    } else {
      list.add(minutes);
    }
    list.sort();
    return _save(state.copyWith(minutesBefore: list.isEmpty ? [0] : list));
  }

  Future<void> setMinutesBefore(List<int> minutes) {
    final list = minutes.isEmpty ? [0] : ([...minutes]..sort());
    return _save(state.copyWith(minutesBefore: list));
  }

  Future<void> setRepeatIfMissed(bool v) =>
      _save(state.copyWith(repeatIfMissed: v), reschedule: false);

  Future<void> setRepeatInterval(int minutes) =>
      _save(state.copyWith(repeatIntervalMinutes: minutes), reschedule: false);

  Future<void> setDailySummary(bool v) =>
      _save(state.copyWith(dailySummaryEnabled: v), reschedule: false);

  Future<void> setSummaryTime(int hour, int minute) => _save(
    state.copyWith(summaryHour: hour, summaryMinute: minute),
    reschedule: false,
  );
}

final reminderSettingsProvider =
    NotifierProvider<ReminderSettingsNotifier, ReminderSettings>(
      ReminderSettingsNotifier.new,
    );

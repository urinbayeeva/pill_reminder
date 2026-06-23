import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/pill.dart';
import '../services/hive_service.dart';
import 'pill_provider.dart';
import 'service_providers.dart';

class PillStats {
  const PillStats({
    required this.todayTaken,
    required this.todayTotal,
    required this.weeklyAdherence,
    required this.currentStreak,
    required this.bestStreak,
    required this.totalTaken,
    required this.activeCount,
  });

  final int todayTaken;
  final int todayTotal;
  final int weeklyAdherence;
  final int currentStreak;
  final int bestStreak;
  final int totalTaken;
  final int activeCount;

  double get todayProgress => todayTotal == 0 ? 0 : todayTaken / todayTotal;
}

int _expectedFor(List<Pill> pills, DateTime date) {
  return pills
      .where((p) => p.isActive && p.isScheduledForDate(date))
      .fold(0, (sum, p) => sum + p.scheduledMinutes.length);
}

int _takenFor(HiveService hive, DateTime date) {
  return hive.getLogsForDate(date).where((l) => l.isTaken).length;
}

final statsProvider = Provider<PillStats>((ref) {
  ref.watch(logRevisionProvider);
  final pills = ref.watch(pillsProvider);
  final hive = ref.watch(hiveServiceProvider);
  final now = DateTime.now();

  var totalExpected = 0;
  var totalTaken = 0;
  for (var i = 0; i < 7; i++) {
    final date = now.subtract(Duration(days: i));
    totalExpected += _expectedFor(pills, date);
    totalTaken += _takenFor(hive, date);
  }
  final adherence = totalExpected > 0
      ? (totalTaken / totalExpected * 100).round()
      : 0;

  var currentStreak = 0;
  for (var i = 0; i < 365; i++) {
    final date = now.subtract(Duration(days: i));
    final expected = _expectedFor(pills, date);
    if (expected == 0) continue;
    final taken = _takenFor(hive, date);
    if (taken >= expected) {
      currentStreak++;
    } else {
      if (i == 0) continue;
      break;
    }
  }

  var bestStreak = 0;
  var run = 0;
  for (var i = 90; i >= 0; i--) {
    final date = now.subtract(Duration(days: i));
    final expected = _expectedFor(pills, date);
    if (expected == 0) continue;
    final taken = _takenFor(hive, date);
    if (taken >= expected) {
      run++;
      if (run > bestStreak) bestStreak = run;
    } else {
      run = 0;
    }
  }
  if (currentStreak > bestStreak) bestStreak = currentStreak;

  return PillStats(
    todayTaken: _takenFor(hive, now),
    todayTotal: _expectedFor(pills, now),
    weeklyAdherence: adherence,
    currentStreak: currentStreak,
    bestStreak: bestStreak,
    totalTaken: hive.totalTakenCount,
    activeCount: pills.where((p) => p.isActive).length,
  );
});

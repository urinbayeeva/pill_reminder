import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../models/pill.dart';
import '../models/pill_log.dart';

Future<void> seedDemoData(SharedPreferences prefs) async {
  await prefs.setString(AppConstants.prefUserName, 'Samandar');

  final pillsBox = Hive.box<Pill>(AppConstants.pillsBox);
  if (pillsBox.isNotEmpty) return;

  final pills = <Pill>[
    Pill(
      name: 'Metformin',
      dose: '500mg',
      colorIndex: 0,
      scheduledMinutes: [480, 1200],
      frequency: AppConstants.freqDaily,
      note: 'Ovqatdan keyin iching',
    ),
    Pill(
      name: 'Vitamin D3',
      dose: '2000 IU',
      colorIndex: 3,
      scheduledMinutes: [540],
      frequency: AppConstants.freqDaily,
    ),
    Pill(
      name: 'Omega-3',
      dose: '1 kapsula',
      colorIndex: 1,
      scheduledMinutes: [780],
      frequency: AppConstants.freqWeekdays,
    ),
    Pill(
      name: 'Magniy',
      dose: '400mg',
      colorIndex: 2,
      scheduledMinutes: [1320],
      frequency: AppConstants.freqDaily,
    ),
  ];
  for (final p in pills) {
    await pillsBox.put(p.id, p);
  }

  final logsBox = Hive.box<PillLog>(AppConstants.logsBox);
  final now = DateTime.now();
  final met = pills[0];
  final vit = pills[1];
  final logs = [
    PillLog(
      pillId: met.id,
      scheduledAt: DateTime(now.year, now.month, now.day, 8, 0),
      takenAt: DateTime(now.year, now.month, now.day, 8, 5),
      status: LogStatus.taken,
    ),
    PillLog(
      pillId: vit.id,
      scheduledAt: DateTime(now.year, now.month, now.day, 9, 0),
      takenAt: DateTime(now.year, now.month, now.day, 9, 2),
      status: LogStatus.taken,
    ),
  ];
  for (final l in logs) {
    await logsBox.put(l.id, l);
  }
}

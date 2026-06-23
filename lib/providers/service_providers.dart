import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/hive_service.dart';
import '../services/notification_service.dart';
import '../services/schedule_service.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider main() da override qilinadi',
  );
});

final hiveServiceProvider = Provider<HiveService>((ref) => HiveService());

final notificationServiceProvider = Provider<NotificationService>(
  (ref) => NotificationService(),
);

final scheduleServiceProvider = Provider<ScheduleService>(
  (ref) => ScheduleService(),
);

class LogRevision extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state = state + 1;
}

final logRevisionProvider = NotifierProvider<LogRevision, int>(LogRevision.new);

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../core/constants/app_constants.dart';
import '../models/pill.dart';
import '../models/reminder_settings.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const String _channelId = 'pill_reminder_channel';
  static const String _channelName = 'Dori eslatmalari';

  static bool get _supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  static Future<void> init() async {
    if (!_supported) return;
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    await _plugin.initialize(
      settings: const InitializationSettings(android: android, iOS: ios),
      onDidReceiveNotificationResponse: _onTap,
    );
  }

  Future<bool> requestPermissions() async {
    if (!_supported) return false;
    var granted = false;

    if (defaultTargetPlatform == TargetPlatform.android) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      granted = await android?.requestNotificationsPermission() ?? false;
      await android?.requestExactAlarmsPermission();
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      granted =
          await ios?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          false;
    }
    return granted;
  }

  Future<bool> hasPermission() async {
    if (!_supported) return false;
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      final s = await ios?.checkPermissions();
      return s?.isAlertEnabled ?? false;
    }
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    return await android?.areNotificationsEnabled() ?? false;
  }

  Future<void> showTestNow() async {
    if (!_supported) return;
    await _plugin.show(
      id: 990001,
      title: 'Pillab sinovi',
      body: 'Bildirishnomalar ishlayapti',
      notificationDetails: _details(ReminderSettings.defaults()),
    );
  }

  Future<void> scheduleTestIn(Duration delay) async {
    if (!_supported) return;
    final scheduled = tz.TZDateTime.from(DateTime.now().add(delay), tz.local);
    await _plugin.zonedSchedule(
      id: 990002,
      title: 'Pillab — rejalashtirilgan sinov',
      body: '${delay.inSeconds} soniyalik eslatma keldi',
      scheduledDate: scheduled,
      notificationDetails: _details(ReminderSettings.defaults()),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  Future<void> schedulePillNotifications(
    Pill pill,
    ReminderSettings settings,
  ) async {
    if (!_supported || !pill.isActive || !settings.pushEnabled) return;

    final details = _details(settings);
    final now = DateTime.now();

    for (var day = 0; day < AppConstants.scheduleHorizonDays; day++) {
      final date = now.add(Duration(days: day));
      if (!pill.isScheduledForDate(date)) continue;

      for (final minutes in pill.scheduledMinutes) {
        final hour = minutes ~/ 60;
        final minute = minutes % 60;

        final befores = <int>{0, ...settings.minutesBefore}.toList();

        for (final before in befores) {
          final local = DateTime(
            date.year,
            date.month,
            date.day,
            hour,
            minute,
          ).subtract(Duration(minutes: before));
          final scheduled = tz.TZDateTime.from(local, tz.local);

          if (scheduled.isBefore(tz.TZDateTime.now(tz.local))) continue;

          final id = _notifId(pill.id, day, minutes, before);
          final body = before == 0
              ? '${pill.dose} · Hozir iching'
              : '${pill.dose} · $before daqiqadan keyin';

          try {
            await _plugin.zonedSchedule(
              id: id,
              title: '${pill.name} vaqti keldi',
              body: body,
              scheduledDate: scheduled,
              notificationDetails: details,
              androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
              payload: pill.id,
            );
          } catch (_) {
            try {
              await _plugin.zonedSchedule(
                id: id,
                title: '${pill.name} vaqti keldi',
                body: body,
                scheduledDate: scheduled,
                notificationDetails: details,
                androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
                payload: pill.id,
              );
            } catch (_) {}
          }
        }
      }
    }
  }

  Future<void> cancelPillNotifications(String pillId) async {
    if (!_supported) return;
    final pending = await _plugin.pendingNotificationRequests();
    for (final n in pending) {
      if (n.payload == pillId) {
        await _plugin.cancel(id: n.id);
      }
    }
  }

  Future<void> reschedulePillNotifications(
    Pill pill,
    ReminderSettings settings,
  ) async {
    await cancelPillNotifications(pill.id);
    await schedulePillNotifications(pill, settings);
  }

  Future<void> rescheduleAll(
    List<Pill> pills,
    ReminderSettings settings,
  ) async {
    if (!_supported) return;
    await _plugin.cancelAll();
    for (final p in pills) {
      await schedulePillNotifications(p, settings);
    }
  }

  Future<void> cancelAll() async {
    if (!_supported) return;
    await _plugin.cancelAll();
  }

  NotificationDetails _details(ReminderSettings s) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: 'Dori qabul qilish vaqti haqida eslatmalar',
        importance: Importance.max,
        priority: Priority.high,
        enableVibration: s.vibrationEnabled,
        playSound: s.soundEnabled,
        category: AndroidNotificationCategory.reminder,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: s.soundEnabled,
      ),
    );
  }

  static int _notifId(String pillId, int day, int minutes, int before) {
    return (pillId.hashCode + day * 100000 + minutes * 100 + before).abs() %
        2147483647;
  }

  static void _onTap(NotificationResponse response) {}
}

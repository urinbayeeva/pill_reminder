# Pill Reminder — Flutter Loyiha Texnik Spetsifikatsiyasi

> **Maqsad:** Foydalanuvchi o'z ismini kiritadi, dorilarini qo'shadi, qabul vaqtlarini belgilaydi va ilova push bildirishnoma yuboradi. Auth yo'q. Backend yo'q. To'liq offline.

---

## 1. Loyiha Umumiy Ko'rinishi

| Parametr | Qiymat |
|---|---|
| Platforma | Flutter 3.x (iOS + Android) |
| Arxitektura | MVVM + Riverpod |
| Ma'lumot saqlash | Hive (local NoSQL) |
| Bildirishnoma | flutter_local_notifications |
| Navigatsiya | go_router |
| Minimum SDK | Android 21 / iOS 13 |
| Til | O'zbek (i18n kengaytirish imkoniyati bilan) |

---

## 2. Texnologiyalar va Paketlar

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State Management
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5

  # Local Database
  hive_flutter: ^1.1.0

  # Navigation
  go_router: ^14.2.0

  # Notifications
  flutter_local_notifications: ^17.2.0
  timezone: ^0.9.4

  # UI
  flutter_svg: ^2.0.10
  google_fonts: ^6.2.1
  gap: ^3.0.1

  # Utils
  uuid: ^4.4.0
  intl: ^0.19.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.9
  hive_generator: ^2.0.1
  riverpod_generator: ^2.4.0
  flutter_lints: ^4.0.0
```

---

## 3. Papka Strukturasi

```
lib/
├── main.dart                          # App entry point, Hive init, ProviderScope
├── app.dart                           # GoRouter setup, MaterialApp.router
│
├── core/
│   ├── theme/
│   │   ├── app_theme.dart             # Light va Dark theme
│   │   ├── app_colors.dart            # Barcha rang konstantalari
│   │   └── app_text_styles.dart       # Typography
│   ├── constants/
│   │   ├── app_constants.dart         # Hive box nomlari, default qiymatlar
│   │   └── notification_constants.dart
│   └── utils/
│       ├── date_utils.dart            # Vaqt formatlash helperlari
│       └── notification_helper.dart   # Notification scheduling logikasi
│
├── models/
│   ├── pill.dart                      # @HiveType Pill modeli
│   ├── pill.g.dart                    # Generated
│   ├── reminder.dart                  # @HiveType Reminder modeli
│   ├── reminder.g.dart                # Generated
│   ├── schedule_entry.dart            # Bir kunlik jadval yozuvi
│   └── pill_log.dart                  # Qabul tarixi yozuvi
│
├── services/
│   ├── hive_service.dart              # Hive CRUD operatsiyalari
│   ├── notification_service.dart      # flutter_local_notifications wrapper
│   └── schedule_service.dart          # Timeline hisoblash logikasi
│
├── providers/
│   ├── user_provider.dart             # Foydalanuvchi ismi (SharedPrefs)
│   ├── pill_provider.dart             # Dorilar CRUD state
│   ├── schedule_provider.dart         # Bugungi jadval state
│   ├── reminder_provider.dart         # Eslatma sozlamalari state
│   └── stats_provider.dart           # Statistika (streak, muvofiqlik %)
│
├── views/
│   ├── onboarding/
│   │   └── onboarding_screen.dart     # Ism kiritish (birinchi ochilish)
│   ├── home/
│   │   ├── home_screen.dart
│   │   └── widgets/
│   │       ├── next_pill_card.dart
│   │       ├── stat_row.dart
│   │       └── today_timeline.dart
│   ├── pills/
│   │   ├── pills_screen.dart
│   │   ├── add_pill_screen.dart       # 3 bosqichli bottom sheet
│   │   ├── pill_detail_sheet.dart     # Detail + actions
│   │   └── widgets/
│   │       └── pill_list_card.dart
│   ├── schedule/
│   │   ├── schedule_screen.dart
│   │   └── widgets/
│   │       ├── week_day_row.dart
│   │       └── timeline_slot.dart
│   ├── reminders/
│   │   ├── reminders_screen.dart
│   │   └── widgets/
│   │       └── reminder_toggle_card.dart
│   └── profile/
│       ├── profile_screen.dart
│       └── widgets/
│           └── pref_list_tile.dart
│
└── widgets/                           # Global reusable widgets
    ├── app_bottom_nav.dart
    ├── pill_icon_widget.dart
    ├── time_badge.dart
    └── empty_state_widget.dart
```

---

## 4. Ma'lumot Modellari

### 4.1 Pill modeli

```dart
// lib/models/pill.dart
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'pill.g.dart';

@HiveType(typeId: 0)
class Pill extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String name;           // "Metformin"

  @HiveField(2)
  late String dose;           // "500mg"

  @HiveField(3)
  late int colorIndex;        // 0=purple, 1=teal, 2=coral, 3=amber

  @HiveField(4)
  late List<int> scheduledMinutes; // [480, 1200] — tundan beri minutlar (08:00 = 480)

  @HiveField(5)
  late String frequency;      // "daily" | "weekdays" | "alternate" | "custom"

  @HiveField(6)
  late List<int> customDays;  // [1,2,3,4,5] — weekday indexlar (frequency="custom" uchun)

  @HiveField(7)
  late bool isActive;

  @HiveField(8)
  late DateTime createdAt;

  @HiveField(9)
  String? note;               // Ixtiyoriy eslatma matni

  Pill({
    String? id,
    required this.name,
    required this.dose,
    required this.colorIndex,
    required this.scheduledMinutes,
    required this.frequency,
    List<int>? customDays,
    this.isActive = true,
    this.note,
    DateTime? createdAt,
  }) {
    this.id = id ?? const Uuid().v4();
    this.customDays = customDays ?? [];
    this.createdAt = createdAt ?? DateTime.now();
  }

  /// Bu dori bugun qabul qilinishi kerakmi?
  bool isScheduledForDate(DateTime date) {
    switch (frequency) {
      case 'daily':
        return true;
      case 'weekdays':
        return date.weekday <= 5;
      case 'alternate':
        final diff = date.difference(createdAt).inDays;
        return diff % 2 == 0;
      case 'custom':
        return customDays.contains(date.weekday);
      default:
        return false;
    }
  }

  /// Har bir vaqt uchun TimeOfDay qaytaradi
  List<TimeOfDay> get scheduledTimes {
    return scheduledMinutes.map((m) => TimeOfDay(
      hour: m ~/ 60,
      minute: m % 60,
    )).toList();
  }
}

class TimeOfDay {
  final int hour;
  final int minute;
  const TimeOfDay({required this.hour, required this.minute});
  String format() => '${hour.toString().padLeft(2,'0')}:${minute.toString().padLeft(2,'0')}';
}
```

### 4.2 PillLog modeli (qabul tarixi)

```dart
// lib/models/pill_log.dart
@HiveType(typeId: 1)
class PillLog extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String pillId;

  @HiveField(2)
  late DateTime scheduledAt;   // Qabul qilinishi kerak edi

  @HiveField(3)
  late DateTime? takenAt;      // Haqiqatan qabul qilingan vaqt (null = o'tkazib yuborildi)

  @HiveField(4)
  late LogStatus status;       // taken | skipped | missed

  bool get isTaken => status == LogStatus.taken;
}

@HiveType(typeId: 2)
enum LogStatus {
  @HiveField(0) taken,
  @HiveField(1) skipped,
  @HiveField(2) missed,
}
```

### 4.3 ReminderSettings modeli

```dart
// lib/models/reminder.dart
@HiveType(typeId: 3)
class ReminderSettings extends HiveObject {
  @HiveField(0)
  late bool pushEnabled;          // Push bildirishnoma yoqilgan/o'chirilgan

  @HiveField(1)
  late List<int> minutesBefore;   // [5, 15] — vaqtdan necha daqiqa oldin

  @HiveField(2)
  late bool soundEnabled;

  @HiveField(3)
  late bool vibrationEnabled;

  @HiveField(4)
  late bool repeatIfMissed;       // Qabul qilinmasa qayta eslatsin

  @HiveField(5)
  late int repeatIntervalMinutes; // Takroriy eslatma intervali

  @HiveField(6)
  late int maxRepeatCount;        // Maksimal takror soni

  @HiveField(7)
  late bool dailySummaryEnabled;  // Kunlik xulosa

  @HiveField(8)
  late int summaryHour;           // Xulosa vaqti (soat)

  @HiveField(9)
  late int summaryMinute;
}
```

---

## 5. Providers (Riverpod)

### 5.1 PillProvider

```dart
// lib/providers/pill_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pill_provider.g.dart';

@riverpod
class PillNotifier extends _$PillNotifier {
  late HiveService _hive;

  @override
  List<Pill> build() {
    _hive = ref.read(hiveServiceProvider);
    return _hive.getAllPills();
  }

  Future<void> addPill(Pill pill) async {
    await _hive.savePill(pill);
    await ref.read(notificationServiceProvider).schedulePillNotifications(pill);
    state = _hive.getAllPills();
  }

  Future<void> updatePill(Pill pill) async {
    await _hive.savePill(pill);
    await ref.read(notificationServiceProvider).reschedulePillNotifications(pill);
    state = _hive.getAllPills();
  }

  Future<void> deletePill(String pillId) async {
    await _hive.deletePill(pillId);
    await ref.read(notificationServiceProvider).cancelPillNotifications(pillId);
    state = _hive.getAllPills();
  }

  Future<void> toggleActive(String pillId) async {
    final pill = state.firstWhere((p) => p.id == pillId);
    pill.isActive = !pill.isActive;
    await updatePill(pill);
  }
}
```

### 5.2 ScheduleProvider

```dart
// lib/providers/schedule_provider.dart
@riverpod
class ScheduleNotifier extends _$ScheduleNotifier {
  @override
  List<ScheduleEntry> build() {
    final pills = ref.watch(pillNotifierProvider);
    final logs = ref.read(hiveServiceProvider).getLogsForDate(DateTime.now());
    return ref.read(scheduleServiceProvider).buildDaySchedule(
      pills: pills,
      logs: logs,
      date: DateTime.now(),
    );
  }

  Future<void> markTaken(String pillId, DateTime scheduledAt) async {
    final log = PillLog(
      pillId: pillId,
      scheduledAt: scheduledAt,
      takenAt: DateTime.now(),
      status: LogStatus.taken,
    );
    await ref.read(hiveServiceProvider).saveLog(log);
    ref.invalidateSelf();
  }

  Future<void> markSkipped(String pillId, DateTime scheduledAt) async {
    final log = PillLog(
      pillId: pillId,
      scheduledAt: scheduledAt,
      takenAt: null,
      status: LogStatus.skipped,
    );
    await ref.read(hiveServiceProvider).saveLog(log);
    ref.invalidateSelf();
  }
}
```

### 5.3 StatsProvider

```dart
// lib/providers/stats_provider.dart
@riverpod
PillStats pillStats(PillStatsRef ref) {
  final hive = ref.watch(hiveServiceProvider);
  final pills = ref.watch(pillNotifierProvider);

  final last7Days = List.generate(7, (i) =>
    DateTime.now().subtract(Duration(days: i)));

  int totalExpected = 0;
  int totalTaken = 0;
  int streak = 0;

  for (final date in last7Days) {
    final dayPills = pills.where((p) => p.isScheduledForDate(date)).toList();
    final expected = dayPills.fold(0, (sum, p) => sum + p.scheduledMinutes.length);
    final logs = hive.getLogsForDate(date);
    final taken = logs.where((l) => l.isTaken).length;

    totalExpected += expected;
    totalTaken += taken;

    if (taken == expected && expected > 0) streak++;
    else if (date != DateTime.now()) break; // streak uzildi
  }

  final adherence = totalExpected > 0
    ? (totalTaken / totalExpected * 100).round()
    : 0;

  return PillStats(
    todayTaken: hive.getLogsForDate(DateTime.now())
      .where((l) => l.isTaken).length,
    todayTotal: pills
      .where((p) => p.isScheduledForDate(DateTime.now()))
      .fold(0, (s, p) => s + p.scheduledMinutes.length),
    weeklyAdherence: adherence,
    currentStreak: streak,
  );
}

class PillStats {
  final int todayTaken;
  final int todayTotal;
  final int weeklyAdherence;
  final int currentStreak;
  const PillStats({...});
}
```

---

## 6. Notification Service

```dart
// lib/services/notification_service.dart
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    await _plugin.initialize(
      const InitializationSettings(android: androidSettings, iOS: iosSettings),
      onDidReceiveNotificationResponse: _onNotificationTap,
    );
  }

  /// Dori uchun barcha kelajakdagi bildirishnomalarni rejalashtiradi (30 kun)
  Future<void> schedulePillNotifications(Pill pill) async {
    if (!pill.isActive) return;

    final settings = await _getReminderSettings();
    final minutesBefore = settings.minutesBefore;

    for (int day = 0; day < 30; day++) {
      final date = DateTime.now().add(Duration(days: day));
      if (!pill.isScheduledForDate(date)) continue;

      for (final minutes in pill.scheduledMinutes) {
        final hour = minutes ~/ 60;
        final minute = minutes % 60;

        for (final before in minutesBefore) {
          final scheduleTime = tz.TZDateTime(
            tz.local,
            date.year, date.month, date.day,
            hour, minute,
          ).subtract(Duration(minutes: before));

          if (scheduleTime.isBefore(DateTime.now())) continue;

          final notifId = _generateNotifId(pill.id, day, minutes, before);

          await _plugin.zonedSchedule(
            notifId,
            '${pill.name} vaqti keldi',
            '${pill.dose} · ${before == 0 ? "Hozir iching!" : "$before daqiqadan keyin"}',
            scheduleTime,
            _buildNotifDetails(settings),
            androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
            uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          );
        }
      }
    }
  }

  Future<void> cancelPillNotifications(String pillId) async {
    // pillId ga tegishli barcha notificationlarni bekor qilish
    final pending = await _plugin.pendingNotificationRequests();
    for (final n in pending) {
      if (n.payload?.startsWith(pillId) == true) {
        await _plugin.cancel(n.id);
      }
    }
  }

  Future<void> reschedulePillNotifications(Pill pill) async {
    await cancelPillNotifications(pill.id);
    await schedulePillNotifications(pill);
  }

  static NotificationDetails _buildNotifDetails(ReminderSettings s) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        'pill_reminder_channel',
        'Dori eslatmalari',
        channelDescription: 'Dori qabul qilish vaqti haqida bildirishnomalar',
        importance: Importance.high,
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

  static int _generateNotifId(String pillId, int day, int minutes, int before) {
    return (pillId.hashCode + day * 10000 + minutes * 100 + before).abs() % 2147483647;
  }

  static void _onNotificationTap(NotificationResponse response) {
    // Deep link: dori detail sahifasini ochish
  }
}
```

---

## 7. Navigatsiya (go_router)

```dart
// lib/app.dart
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  redirect: (context, state) {
    final userName = ref.read(userProvider);
    if (userName.isEmpty) return '/onboarding';
    return null;
  },
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (_, __) => const OnboardingScreen(),
    ),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (_, __, child) => ScaffoldWithBottomNav(child: child),
      routes: [
        GoRoute(path: '/home',      builder: (_, __) => const HomeScreen()),
        GoRoute(path: '/pills',     builder: (_, __) => const PillsScreen()),
        GoRoute(path: '/schedule',  builder: (_, __) => const ScheduleScreen()),
        GoRoute(path: '/reminders', builder: (_, __) => const RemindersScreen()),
        GoRoute(path: '/profile',   builder: (_, __) => const ProfileScreen()),
      ],
    ),
  ],
);
```

---

## 8. Ekranlar va Funksionallik

### 8.1 Onboarding ekrani
- Faqat **birinchi ochilishda** ko'rsatiladi
- Foydalanuvchi ismini kiritadi (`TextFormField`)
- "Boshlash" tugmasi bosilganda ism `SharedPreferences` ga saqlanadi
- Avtomatik `/home` ga yo'naltiriladi
- Eslatma ruxsati (`permission_handler`) so'raladi

### 8.2 Bosh sahifa (`/home`)
- `StatsRow`: bugun ichildi (X/Y), haftalik muvofiqlik foizi
- `NextPillCard`: eng yaqin kutilayotgan dori, "Ichdim" va "O'tkazdim" tugmalari
- `TodayTimeline`: barcha bugungi vaqtlar, holat (done / next / idle / missed)

### 8.3 Dorilar ekrani (`/pills`)
- `PillListCard`: har bir dori uchun karta
- Kartani bosish → `PillDetailSheet` (bottom sheet)
  - Tahrirlash, Eslatma, To'xtatish, O'chirish amallar
  - O'chirishda tasdiq dialog
- FAB yoki `+` tugma → `AddPillScreen`

### 8.4 Dori qo'shish — 3 bosqich (`AddPillScreen`)

**Bosqich 1 — Ma'lumot:**
- Dori nomi (required, min 2 harf)
- Dozasi (required)
- Rang tanlash (4 variant: purple, teal, coral, amber)

**Bosqich 2 — Jadval:**
- Tezlik: Har kuni / Hafta kunlari / Har ikki kunda / Maxsus kunlar
- Maxsus kunlar tanlanganda hafta kunlari ko'rsatiladi (MultiSelect)
- Vaqtlar: preset chips (Ertalab 08:00, Tushlik 13:00, Kechqurun 20:00) + qo'lda qo'shish (`TimePicker`)

**Bosqich 3 — Eslatma:**
- Toggle: eslatma yoqilsin/o'chirilsin
- Necha daqiqa oldin (5 / 10 / 15 / 30 / 60 daqiqa — MultiSelect chips)
- Ixtiyoriy eslatma matni
- "Saqlash" → provider orqali Hive ga yoziladi, notificationlar rejalashtiriladi

### 8.5 Jadval ekrani (`/schedule`)
- Hafta kunlari scroll qiluvchi qator
- Tanlangan kun uchun timeline
- Har bir slot bosilganda "Ichdim" / "O'tkazdim" tanlash imkoniyati

### 8.6 Eslatmalar ekrani (`/reminders`)
- Push bildirishnoma toggle
- Ovoz va titroq toggle
- Takroriy eslatma toggle + interval sozlamasi
- Kunlik xulosa toggle + vaqti

### 8.7 Profil ekrani (`/profile`)
- Avatar (ism bosh harflari)
- Ism tahrirlash
- Vaqt zonasi (avtomatik aniqlanadi)
- Til sozlamasi (kelajak uchun)
- Statistika: jami ichildi, eng uzun ketma-ketlik
- Ilova haqida

---

## 9. Hive Service

```dart
// lib/services/hive_service.dart
class HiveService {
  static const String pillsBox = 'pills';
  static const String logsBox = 'pill_logs';
  static const String settingsBox = 'reminder_settings';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(PillAdapter());
    Hive.registerAdapter(PillLogAdapter());
    Hive.registerAdapter(LogStatusAdapter());
    Hive.registerAdapter(ReminderSettingsAdapter());
    await Hive.openBox<Pill>(pillsBox);
    await Hive.openBox<PillLog>(logsBox);
    await Hive.openBox<ReminderSettings>(settingsBox);
  }

  List<Pill> getAllPills() =>
    Hive.box<Pill>(pillsBox).values.toList();

  Future<void> savePill(Pill pill) =>
    Hive.box<Pill>(pillsBox).put(pill.id, pill);

  Future<void> deletePill(String id) =>
    Hive.box<Pill>(pillsBox).delete(id);

  List<PillLog> getLogsForDate(DateTime date) {
    return Hive.box<PillLog>(logsBox).values
      .where((l) =>
        l.scheduledAt.year == date.year &&
        l.scheduledAt.month == date.month &&
        l.scheduledAt.day == date.day)
      .toList();
  }

  Future<void> saveLog(PillLog log) =>
    Hive.box<PillLog>(logsBox).put(log.id, log);

  ReminderSettings getSettings() =>
    Hive.box<ReminderSettings>(settingsBox).get('settings') ??
    ReminderSettings.defaults();

  Future<void> saveSettings(ReminderSettings s) =>
    Hive.box<ReminderSettings>(settingsBox).put('settings', s);
}
```

---

## 10. main.dart

```dart
// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest.dart' as tz;

import 'services/hive_service.dart';
import 'services/notification_service.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Hive ishga tushiriladi
  await HiveService.init();

  // Timezone ishga tushiriladi
  tz.initializeTimeZones();

  // Notification ishga tushiriladi
  await NotificationService.init();

  runApp(
    const ProviderScope(
      child: PillReminderApp(),
    ),
  );
}
```

---

## 11. Xavfsizlik va Muhim Eslatmalar

```
⚠️  Android: AndroidManifest.xml ga qo'shilishi shart:
    <uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM"/>
    <uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>

⚠️  iOS: Info.plist ga qo'shilishi shart:
    NSUserNotificationUsageDescription

⚠️  build_runner ishlatilishi shart (kod generatsiya):
    flutter pub run build_runner build --delete-conflicting-outputs

⚠️  Hive typeId lari unikal bo'lishi shart:
    Pill=0, PillLog=1, LogStatus=2, ReminderSettings=3

⚠️  Notification ID lari 2,147,483,647 dan oshmasligi shart (int32 chegarasi)
```

---

## 12. Kengaytirish Imkoniyatlari (Kelajak uchun)

| Funksiya | Texnologiya |
|---|---|
| Dori rasmini yuklash | `image_picker` + Hive binary |
| Dori tugash sanasi eslatmasi | `flutter_local_notifications` (scheduled) |
| Ma'lumotlarni eksport qilish | `share_plus` + JSON/CSV |
| Widget (Android/iOS) | `home_widget` paketi |
| Tabletga moslashuv | `adaptive_layout` |
| Ko'p til | `flutter_localizations` + ARB fayllar |

---

*Spetsifikatsiya versiyasi: 1.0 · Tuzilgan: 2026*

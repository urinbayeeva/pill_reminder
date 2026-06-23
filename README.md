# 💊 Pillab — Dori eslatuvchi

Pillab — to'liq **offline** ishlaydigan dori eslatuvchi ilova. Foydalanuvchi ismini kiritadi,
dorilarini qo'shadi, qabul vaqtlarini belgilaydi va ilova vaqtida push bildirishnoma yuboradi.
Auth yo'q, backend yo'q — barcha ma'lumotlar faqat qurilmada saqlanadi.

> Platformalar: **iOS + Android** · Til: **O'zbekcha** · Tema: **Light (oq)**

---

## ✨ Asosiy imkoniyatlar

- **Onboarding** — ism kiritish va bildirishnoma ruxsatini so'rash
- **Bosh sahifa** — bugungi progress (ring), ketma-ketlik (streak), haftalik muvofiqlik, keyingi dori kartasi va kunlik timeline
- **Jadval** — oy va kun tasmasi (kunlik dorilar rangli nuqtalar bilan), tanlangan kun timeline'i
- **Dorilar** — CRUD: 3 bosqichli qo'shish oqimi (ma'lumot → jadval → eslatma), tahrirlash, to'xtatish, o'chirish
- **Eslatmalar** — push/ovoz/titroq, necha daqiqa oldin eslatish, takroriy eslatma, kunlik xulosa, **sinov bildirishnomasi** tugmasi
- **Profil** — statistika, ism tahrirlash, ilova haqida
- **Bildirishnomalar** — vaqt zonasidan mustaqil aniq rejalashtirish; dori vaqtining o'zida + oldindan eslatmalar

---

## 🏗 Texnologiyalar

| Qatlam | Texnologiya |
|---|---|
| UI | Flutter 3.x (Dart `^3.11`) |
| State management | Riverpod 3 (`flutter_riverpod`, codegen'siz `Notifier`) |
| Navigatsiya | `go_router` 17 |
| Lokal ma'lumot | Hive 2 (adapterlar **qo'lda** yozilgan — `build_runner` yo'q) |
| Bildirishnoma | `flutter_local_notifications` 22 + `timezone` + `flutter_timezone` |
| Sozlama | `shared_preferences` (foydalanuvchi ismi) |
| Responsiv | `flutter_screenutil` |
| Shrift | **Sora** (assets'ga bundle qilingan — offline) |
| Boshqa | `uuid`, `intl` |

---

## 🎨 Dizayn tizimi

To'liq maxsus, "AI ko'rinishidan" xoli, oqlangan dizayn tizimi:

- **Material icon ISHLATILMAYDI** — barcha ~36 ikonka `CustomPainter` bilan chizilgan (`LIcon` / `AppIcon`)
- **Tiniq, solid ranglar** — gradient yo'q, soya yo'q, shaffof (opacity) tint yo'q
- **Ko'k palitra** — `#0F2854` · `#1C4D8D` · `#4988C4` · `#BDE8F5`
- **Pastel dori kartalari** — har kategoriya o'z rangi (ko'k/yashil/pushti/sariq/siyoh)
- **Vaqt-chapda timeline** — chapda vaqt, o'ngda rangli karta, dori turi ikonkasi (kapsula/shprits/tabletka)
- **Markaziy FAB** bilan pastki navigatsiya
- Har bir widget border radius'i **≥ 12**
- Yagona o'zgacha shrift: **Sora**

---

## 📁 Loyiha tuzilmasi

```
lib/
├── main.dart                     # Init (Hive, timezone, notifications) + ProviderScope
├── app.dart                      # GoRouter + ScreenUtilInit + RootShell (4 tab + FAB)
│
├── core/
│   ├── theme/                    # app_colors, app_text_styles, glass_tokens, app_theme
│   ├── constants/                # app_constants
│   └── utils/                    # app_date_utils
│
├── icons/app_icons.dart          # CustomPainter ikonka tizimi (LIcon, AppIcon)
│
├── models/                       # pill, pill_log, reminder_settings, schedule_entry (+ qo'lda Hive adapterlar)
├── services/                     # hive_service, notification_service, schedule_service
├── providers/                    # user, pill, schedule, reminder, stats, service_providers
│
├── widgets/                      # Umumiy komponentlar (liquid_glass, glass_button, glass_bottom_nav,
│                                 #   icon_badge, section_label, timeline_row, pill_glyph, ...)
└── views/
    ├── onboarding/
    ├── home/        + widgets/   # hero_card, next_pill_card, home_greeting, mini_stat, ...
    ├── schedule/    + widgets/   # month_strip, week_strip, day_cell
    ├── pills/       + widgets/   # pill_list_card, step_*, active_chip, info_row
    ├── reminders/   + widgets/   # settings_card, toggle_tile, notification_test
    └── profile/     + widgets/   # profile_card, stat_tile, link_tile, edit_name_sheet, about_sheet
```

Har bir ekran faqat o'z `Screen` klassidan iborat; sub-komponentlar `widgets/` ostida ajratilgan.

---

## 🚀 Ishga tushirish

Talab: Flutter SDK (Dart `^3.11`), iOS uchun Xcode / Android uchun Android SDK.

```bash
flutter pub get
flutter run
```

Demo ma'lumot bilan ko'rish uchun (namuna dorilar + ism seed qilinadi — faqat dev):

```bash
flutter run --dart-define=DEMO=true
```

Tahlil va testlar:

```bash
flutter analyze
flutter test
```

---

## 🔔 Bildirishnomalar haqida

- Rejalashtirish **vaqt zonasidan mustaqil** (`tz.TZDateTime.from`) — qurilma mahalliy vaqtida ishlaydi.
- Har dori uchun **vaqtning o'zida** (0) + sozlamadagi **oldindan eslatmalar** rejalashtiriladi.
- Eslatmalar ekranida **"Sinov bildirishnomasini yuborish"** tugmasi: ruxsatni so'raydi, darhol + 10 soniyalik sinov yuboradi.

Platforma sozlamalari allaqachon qo'shilgan:
- **Android**: `POST_NOTIFICATIONS`, `SCHEDULE_EXACT_ALARM`, `USE_EXACT_ALARM`, `RECEIVE_BOOT_COMPLETED`, `VIBRATE` ruxsatlari, receiverlar va core library desugaring (minSdk 23).
- **iOS**: bildirishnoma ruxsati ishga tushganda so'raladi.

---

## 🗄 Ma'lumot saqlash

Hive box'lari (typeId'lar unikal):

| Model | typeId | Box |
|---|---|---|
| `Pill` | 0 | `pills` |
| `PillLog` | 1 | `pill_logs` |
| `LogStatus` | 2 | — |
| `ReminderSettings` | 3 | `reminder_settings` |

Foydalanuvchi ismi `SharedPreferences` da saqlanadi.

---

## 📜 Litsenziya

Shaxsiy loyiha. Sora shrifti — [SIL Open Font License](https://openfontlicense.org/).

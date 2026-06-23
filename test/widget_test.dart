import 'package:flutter_test/flutter_test.dart';
import 'package:pill_reminder/core/constants/app_constants.dart';
import 'package:pill_reminder/models/pill.dart';

void main() {
  test('daily pill har kuni rejalashtiriladi', () {
    final pill = Pill(
      name: 'Test',
      dose: '500mg',
      colorIndex: 0,
      scheduledMinutes: [480],
      frequency: AppConstants.freqDaily,
    );
    expect(pill.isScheduledForDate(DateTime(2026, 6, 23)), isTrue);
    expect(pill.isScheduledForDate(DateTime(2026, 6, 24)), isTrue);
  });

  test('weekdays pill faqat dushanba-juma', () {
    final pill = Pill(
      name: 'Test',
      dose: '1 tab',
      colorIndex: 1,
      scheduledMinutes: [480],
      frequency: AppConstants.freqWeekdays,
    );
    expect(pill.isScheduledForDate(DateTime(2026, 6, 20)), isFalse);
    expect(pill.isScheduledForDate(DateTime(2026, 6, 22)), isTrue);
  });

  test('custom kunlar to\'g\'ri ishlaydi', () {
    final pill = Pill(
      name: 'Test',
      dose: '1 tab',
      colorIndex: 2,
      scheduledMinutes: [480],
      frequency: AppConstants.freqCustom,
      customDays: [1, 3, 5],
    );
    expect(pill.isScheduledForDate(DateTime(2026, 6, 22)), isTrue);
    expect(pill.isScheduledForDate(DateTime(2026, 6, 23)), isFalse);
  });
}

class AppConstants {
  AppConstants._();

  static const String pillsBox = 'pills';
  static const String logsBox = 'pill_logs';
  static const String settingsBox = 'reminder_settings';
  static const String settingsKey = 'settings';

  static const String prefUserName = 'user_name';

  static const String freqDaily = 'daily';
  static const String freqWeekdays = 'weekdays';
  static const String freqAlternate = 'alternate';
  static const String freqCustom = 'custom';

  static const Map<String, String> freqLabels = {
    freqDaily: 'Har kuni',
    freqWeekdays: 'Hafta kunlari',
    freqAlternate: 'Kun ora',
    freqCustom: 'Maxsus kunlar',
  };

  static const Map<String, int> timePresets = {
    'Ertalab': 8 * 60,
    'Tushlik': 13 * 60,
    'Kechqurun': 20 * 60,
    'Tunda': 22 * 60,
  };

  static const List<int> minutesBeforeOptions = [0, 5, 10, 15, 30, 60];

  static const int scheduleHorizonDays = 30;

  static const List<String> weekdayShort = [
    'Du',
    'Se',
    'Ch',
    'Pa',
    'Ju',
    'Sh',
    'Ya',
  ];

  static const List<String> weekdayFull = [
    'Dushanba',
    'Seshanba',
    'Chorshanba',
    'Payshanba',
    'Juma',
    'Shanba',
    'Yakshanba',
  ];

  static const List<String> monthsFull = [
    'Yanvar',
    'Fevral',
    'Mart',
    'Aprel',
    'May',
    'Iyun',
    'Iyul',
    'Avgust',
    'Sentabr',
    'Oktabr',
    'Noyabr',
    'Dekabr',
  ];
}

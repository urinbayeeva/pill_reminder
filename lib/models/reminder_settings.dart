import 'package:hive/hive.dart';

class ReminderSettings {
  ReminderSettings({
    required this.pushEnabled,
    required this.minutesBefore,
    required this.soundEnabled,
    required this.vibrationEnabled,
    required this.repeatIfMissed,
    required this.repeatIntervalMinutes,
    required this.maxRepeatCount,
    required this.dailySummaryEnabled,
    required this.summaryHour,
    required this.summaryMinute,
  });

  bool pushEnabled;
  List<int> minutesBefore;
  bool soundEnabled;
  bool vibrationEnabled;
  bool repeatIfMissed;
  int repeatIntervalMinutes;
  int maxRepeatCount;
  bool dailySummaryEnabled;
  int summaryHour;
  int summaryMinute;

  factory ReminderSettings.defaults() => ReminderSettings(
    pushEnabled: true,
    minutesBefore: [10],
    soundEnabled: true,
    vibrationEnabled: true,
    repeatIfMissed: false,
    repeatIntervalMinutes: 10,
    maxRepeatCount: 2,
    dailySummaryEnabled: false,
    summaryHour: 21,
    summaryMinute: 0,
  );

  ReminderSettings copyWith({
    bool? pushEnabled,
    List<int>? minutesBefore,
    bool? soundEnabled,
    bool? vibrationEnabled,
    bool? repeatIfMissed,
    int? repeatIntervalMinutes,
    int? maxRepeatCount,
    bool? dailySummaryEnabled,
    int? summaryHour,
    int? summaryMinute,
  }) {
    return ReminderSettings(
      pushEnabled: pushEnabled ?? this.pushEnabled,
      minutesBefore: minutesBefore ?? this.minutesBefore,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      repeatIfMissed: repeatIfMissed ?? this.repeatIfMissed,
      repeatIntervalMinutes:
          repeatIntervalMinutes ?? this.repeatIntervalMinutes,
      maxRepeatCount: maxRepeatCount ?? this.maxRepeatCount,
      dailySummaryEnabled: dailySummaryEnabled ?? this.dailySummaryEnabled,
      summaryHour: summaryHour ?? this.summaryHour,
      summaryMinute: summaryMinute ?? this.summaryMinute,
    );
  }
}

class ReminderSettingsAdapter extends TypeAdapter<ReminderSettings> {
  @override
  final int typeId = 3;

  @override
  ReminderSettings read(BinaryReader reader) {
    final count = reader.readByte();
    final fields = <int, dynamic>{
      for (var i = 0; i < count; i++) reader.readByte(): reader.read(),
    };
    return ReminderSettings(
      pushEnabled: fields[0] as bool,
      minutesBefore: (fields[1] as List).cast<int>(),
      soundEnabled: fields[2] as bool,
      vibrationEnabled: fields[3] as bool,
      repeatIfMissed: fields[4] as bool,
      repeatIntervalMinutes: fields[5] as int,
      maxRepeatCount: fields[6] as int,
      dailySummaryEnabled: fields[7] as bool,
      summaryHour: fields[8] as int,
      summaryMinute: fields[9] as int,
    );
  }

  @override
  void write(BinaryWriter writer, ReminderSettings obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.pushEnabled)
      ..writeByte(1)
      ..write(obj.minutesBefore)
      ..writeByte(2)
      ..write(obj.soundEnabled)
      ..writeByte(3)
      ..write(obj.vibrationEnabled)
      ..writeByte(4)
      ..write(obj.repeatIfMissed)
      ..writeByte(5)
      ..write(obj.repeatIntervalMinutes)
      ..writeByte(6)
      ..write(obj.maxRepeatCount)
      ..writeByte(7)
      ..write(obj.dailySummaryEnabled)
      ..writeByte(8)
      ..write(obj.summaryHour)
      ..writeByte(9)
      ..write(obj.summaryMinute);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReminderSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

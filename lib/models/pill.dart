import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

import '../core/constants/app_constants.dart';

class Pill {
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
  }) : id = id ?? const Uuid().v4(),
       customDays = customDays ?? const [],
       createdAt = createdAt ?? DateTime.now();

  final String id;
  String name;
  String dose;
  int colorIndex;

  List<int> scheduledMinutes;

  String frequency;

  List<int> customDays;

  bool isActive;
  String? note;
  DateTime createdAt;

  bool isScheduledForDate(DateTime date) {
    switch (frequency) {
      case AppConstants.freqDaily:
        return true;
      case AppConstants.freqWeekdays:
        return date.weekday <= 5;
      case AppConstants.freqAlternate:
        final base = DateTime(createdAt.year, createdAt.month, createdAt.day);
        final d = DateTime(date.year, date.month, date.day);
        return d.difference(base).inDays % 2 == 0;
      case AppConstants.freqCustom:
        return customDays.contains(date.weekday);
      default:
        return false;
    }
  }

  List<int> get sortedMinutes => [...scheduledMinutes]..sort();

  String get frequencyLabel => AppConstants.freqLabels[frequency] ?? frequency;

  Pill copyWith({
    String? name,
    String? dose,
    int? colorIndex,
    List<int>? scheduledMinutes,
    String? frequency,
    List<int>? customDays,
    bool? isActive,
    String? note,
  }) {
    return Pill(
      id: id,
      name: name ?? this.name,
      dose: dose ?? this.dose,
      colorIndex: colorIndex ?? this.colorIndex,
      scheduledMinutes: scheduledMinutes ?? this.scheduledMinutes,
      frequency: frequency ?? this.frequency,
      customDays: customDays ?? this.customDays,
      isActive: isActive ?? this.isActive,
      note: note ?? this.note,
      createdAt: createdAt,
    );
  }
}

class PillAdapter extends TypeAdapter<Pill> {
  @override
  final int typeId = 0;

  @override
  Pill read(BinaryReader reader) {
    final count = reader.readByte();
    final fields = <int, dynamic>{
      for (var i = 0; i < count; i++) reader.readByte(): reader.read(),
    };
    return Pill(
      id: fields[0] as String,
      name: fields[1] as String,
      dose: fields[2] as String,
      colorIndex: fields[3] as int,
      scheduledMinutes: (fields[4] as List).cast<int>(),
      frequency: fields[5] as String,
      customDays: (fields[6] as List).cast<int>(),
      isActive: fields[7] as bool,
      createdAt: fields[8] as DateTime,
      note: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Pill obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.dose)
      ..writeByte(3)
      ..write(obj.colorIndex)
      ..writeByte(4)
      ..write(obj.scheduledMinutes)
      ..writeByte(5)
      ..write(obj.frequency)
      ..writeByte(6)
      ..write(obj.customDays)
      ..writeByte(7)
      ..write(obj.isActive)
      ..writeByte(8)
      ..write(obj.createdAt)
      ..writeByte(9)
      ..write(obj.note);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PillAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

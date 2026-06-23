import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

enum LogStatus { taken, skipped, missed }

class PillLog {
  PillLog({
    String? id,
    required this.pillId,
    required this.scheduledAt,
    this.takenAt,
    required this.status,
  }) : id = id ?? const Uuid().v4();

  final String id;
  final String pillId;
  final DateTime scheduledAt;
  final DateTime? takenAt;
  final LogStatus status;

  bool get isTaken => status == LogStatus.taken;

  static String slotKey(String pillId, DateTime scheduledAt) =>
      '$pillId@${scheduledAt.year}-${scheduledAt.month}-${scheduledAt.day}-'
      '${scheduledAt.hour}-${scheduledAt.minute}';

  String get key => slotKey(pillId, scheduledAt);
}

class PillLogAdapter extends TypeAdapter<PillLog> {
  @override
  final int typeId = 1;

  @override
  PillLog read(BinaryReader reader) {
    final count = reader.readByte();
    final fields = <int, dynamic>{
      for (var i = 0; i < count; i++) reader.readByte(): reader.read(),
    };
    return PillLog(
      id: fields[0] as String,
      pillId: fields[1] as String,
      scheduledAt: fields[2] as DateTime,
      takenAt: fields[3] as DateTime?,
      status: fields[4] as LogStatus,
    );
  }

  @override
  void write(BinaryWriter writer, PillLog obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.pillId)
      ..writeByte(2)
      ..write(obj.scheduledAt)
      ..writeByte(3)
      ..write(obj.takenAt)
      ..writeByte(4)
      ..write(obj.status);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PillLogAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class LogStatusAdapter extends TypeAdapter<LogStatus> {
  @override
  final int typeId = 2;

  @override
  LogStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return LogStatus.taken;
      case 1:
        return LogStatus.skipped;
      case 2:
        return LogStatus.missed;
      default:
        return LogStatus.missed;
    }
  }

  @override
  void write(BinaryWriter writer, LogStatus obj) {
    switch (obj) {
      case LogStatus.taken:
        writer.writeByte(0);
      case LogStatus.skipped:
        writer.writeByte(1);
      case LogStatus.missed:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LogStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

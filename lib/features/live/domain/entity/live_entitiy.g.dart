// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'live_entitiy.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LiveEntitiyAdapter extends TypeAdapter<LiveEntitiy> {
  @override
  final int typeId = 3;

  @override
  LiveEntitiy read(final BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LiveEntitiy(
      name: fields[0] as String,
      streamType: fields[1] as String,
      streamId: fields[2] as int,
      streamIcon: fields[3] as String,
      add: fields[4] as String,
      categoryId: fields[5] as String,
      tvArchive: fields[6] as int,
      tvArchiveDuration: fields[7] as int,
    );
  }

  @override
  void write(final BinaryWriter writer, final LiveEntitiy obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.streamType)
      ..writeByte(2)
      ..write(obj.streamId)
      ..writeByte(3)
      ..write(obj.streamIcon)
      ..writeByte(4)
      ..write(obj.add)
      ..writeByte(5)
      ..write(obj.categoryId)
      ..writeByte(6)
      ..write(obj.tvArchive)
      ..writeByte(7)
      ..write(obj.tvArchiveDuration);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(final Object other) =>
      identical(this, other) ||
      other is LiveEntitiyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

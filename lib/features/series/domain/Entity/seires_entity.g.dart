// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seires_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SeriesEntityAdapter extends TypeAdapter<SeriesEntity> {
  @override
  final int typeId = 1;

  @override
  SeriesEntity read(final BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SeriesEntity(
      lastModified: fields[6] as String,
      name: fields[0] as String,
      seriesId: fields[1] as int,
      image: fields[2] as String,
      rating: fields[3] as String,
      raing5base: fields[4] as double,
      categoryId: fields[5] as String,
    );
  }

  @override
  void write(final BinaryWriter writer, final SeriesEntity obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.seriesId)
      ..writeByte(2)
      ..write(obj.image)
      ..writeByte(3)
      ..write(obj.rating)
      ..writeByte(4)
      ..write(obj.raing5base)
      ..writeByte(5)
      ..write(obj.categoryId)
      ..writeByte(6)
      ..write(obj.lastModified);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(final Object other) =>
      identical(this, other) ||
      other is SeriesEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

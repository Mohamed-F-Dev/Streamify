// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_entitiy.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MovieEntitiyAdapter extends TypeAdapter<MovieEntitiy> {
  @override
  final int typeId = 2;

  @override
  MovieEntitiy read(final BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MovieEntitiy(
      name: fields[0] as String,
      streamType: fields[1] as String,
      streamId: fields[2] as int,
      streamIcon: fields[3] as String,
      rating: fields[4] as double,
      rating5based: fields[5] as double,
      added: fields[6] as String,
      categoryId: fields[7] as String,
      containerExtension: fields[8] as String,
    );
  }

  @override
  void write(final BinaryWriter writer, final MovieEntitiy obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.streamType)
      ..writeByte(2)
      ..write(obj.streamId)
      ..writeByte(3)
      ..write(obj.streamIcon)
      ..writeByte(4)
      ..write(obj.rating)
      ..writeByte(5)
      ..write(obj.rating5based)
      ..writeByte(6)
      ..write(obj.added)
      ..writeByte(7)
      ..write(obj.categoryId)
      ..writeByte(8)
      ..write(obj.containerExtension);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(final Object other) =>
      identical(this, other) ||
      other is MovieEntitiyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

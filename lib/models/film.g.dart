// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'film.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FilmAdapter extends TypeAdapter<Film> {
  @override
  final int typeId = 1;

  @override
  Film read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Film(
      id: fields[0] as String,
      createdAt: fields[1] as DateTime,
      remainingShots: fields[2] as int,
      status: fields[3] as FilmStatus,
      developStartAt: fields[4] as DateTime?,
      developEndAt: fields[5] as DateTime?,
      reducedByAds: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Film obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.createdAt)
      ..writeByte(2)
      ..write(obj.remainingShots)
      ..writeByte(3)
      ..write(obj.status)
      ..writeByte(4)
      ..write(obj.developStartAt)
      ..writeByte(5)
      ..write(obj.developEndAt)
      ..writeByte(6)
      ..write(obj.reducedByAds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FilmAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

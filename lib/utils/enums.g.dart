// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enums.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FilmStatusAdapter extends TypeAdapter<FilmStatus> {
  @override
  final int typeId = 0;

  @override
  FilmStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return FilmStatus.ready;
      case 1:
        return FilmStatus.exposing;
      case 2:
        return FilmStatus.developing;
      case 3:
        return FilmStatus.completed;
      default:
        return FilmStatus.ready;
    }
  }

  @override
  void write(BinaryWriter writer, FilmStatus obj) {
    switch (obj) {
      case FilmStatus.ready:
        writer.writeByte(0);
        break;
      case FilmStatus.exposing:
        writer.writeByte(1);
        break;
      case FilmStatus.developing:
        writer.writeByte(2);
        break;
      case FilmStatus.completed:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FilmStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

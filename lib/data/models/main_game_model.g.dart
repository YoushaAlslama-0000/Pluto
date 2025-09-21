// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'main_game_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MainGameModelAdapter extends TypeAdapter<MainGameModel> {
  @override
  final int typeId = 4;

  @override
  MainGameModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MainGameModel(
      fields[88] as int?,
      id: fields[0] as int?,
      title: fields[1] as String?,
      thumbnail: fields[2] as String?,
      status: fields[3] as String?,
      shortDescription: fields[4] as String?,
      description: fields[5] as String?,
      gameUrl: fields[6] as String?,
      genre: fields[7] as String?,
      platform: fields[8] as String?,
      publisher: fields[9] as String?,
      developer: fields[10] as String?,
      releaseDate: fields[11] as String?,
      freetogameProfileUrl: fields[12] as String?,
      minimumSystemRequirements: fields[13] as MinimumSystemRequirements?,
      screenshots: (fields[14] as List?)?.cast<Screenshots>(),
    );
  }

  @override
  void write(BinaryWriter writer, MainGameModel obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.thumbnail)
      ..writeByte(3)
      ..write(obj.status)
      ..writeByte(4)
      ..write(obj.shortDescription)
      ..writeByte(5)
      ..write(obj.description)
      ..writeByte(6)
      ..write(obj.gameUrl)
      ..writeByte(7)
      ..write(obj.genre)
      ..writeByte(8)
      ..write(obj.platform)
      ..writeByte(9)
      ..write(obj.publisher)
      ..writeByte(10)
      ..write(obj.developer)
      ..writeByte(11)
      ..write(obj.releaseDate)
      ..writeByte(12)
      ..write(obj.freetogameProfileUrl)
      ..writeByte(13)
      ..write(obj.minimumSystemRequirements)
      ..writeByte(14)
      ..write(obj.screenshots)
      ..writeByte(88)
      ..write(obj.lastUpdateMillis);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MainGameModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MinimumSystemRequirementsAdapter
    extends TypeAdapter<MinimumSystemRequirements> {
  @override
  final int typeId = 5;

  @override
  MinimumSystemRequirements read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MinimumSystemRequirements(
      os: fields[0] as String?,
      processor: fields[1] as String?,
      memory: fields[2] as String?,
      graphics: fields[3] as String?,
      storage: fields[4] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, MinimumSystemRequirements obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.os)
      ..writeByte(1)
      ..write(obj.processor)
      ..writeByte(2)
      ..write(obj.memory)
      ..writeByte(3)
      ..write(obj.graphics)
      ..writeByte(4)
      ..write(obj.storage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MinimumSystemRequirementsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ScreenshotsAdapter extends TypeAdapter<Screenshots> {
  @override
  final int typeId = 6;

  @override
  Screenshots read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Screenshots(
      id: fields[0] as int?,
      image: fields[1] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Screenshots obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.image);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScreenshotsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

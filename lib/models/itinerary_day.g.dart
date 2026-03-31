// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'itinerary_day.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ItineraryDayAdapter extends TypeAdapter<ItineraryDay> {
  @override
  final int typeId = 5;

  @override
  ItineraryDay read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ItineraryDay(
      dayNumber: fields[0] as int,
      title: fields[1] as String,
      description: fields[2] as String,
      activities: (fields[3] as List).cast<String>(),
      theme: fields[4] as String,
      estimatedCosts: (fields[5] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, ItineraryDay obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.dayNumber)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.activities)
      ..writeByte(4)
      ..write(obj.theme)
      ..writeByte(5)
      ..write(obj.estimatedCosts);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItineraryDayAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

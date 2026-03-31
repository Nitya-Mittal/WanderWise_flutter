// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TripAdapter extends TypeAdapter<Trip> {
  @override
  final int typeId = 0;

  @override
  Trip read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Trip(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      startDate: fields[3] as DateTime,
      endDate: fields[4] as DateTime,
      budget: fields[5] as double,
      destination: fields[6] as String,
      latitude: fields[7] as double,
      longitude: fields[8] as double,
      expenses: (fields[9] as List).cast<Expense>(),
      createdAt: fields[10] as DateTime,
      coverImage: fields[11] as String,
      budgetType: fields[12] as String,
      travelCompanion: fields[13] as String,
      itineraryDays: (fields[14] as List).cast<ItineraryDay>(),
      hotelRecommendations: (fields[15] as List).cast<HotelRecommendation>(),
      flightRecommendations: (fields[16] as List).cast<FlightRecommendation>(),
    );
  }

  @override
  void write(BinaryWriter writer, Trip obj) {
    writer
      ..writeByte(17)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.startDate)
      ..writeByte(4)
      ..write(obj.endDate)
      ..writeByte(5)
      ..write(obj.budget)
      ..writeByte(6)
      ..write(obj.destination)
      ..writeByte(7)
      ..write(obj.latitude)
      ..writeByte(8)
      ..write(obj.longitude)
      ..writeByte(9)
      ..write(obj.expenses)
      ..writeByte(10)
      ..write(obj.createdAt)
      ..writeByte(11)
      ..write(obj.coverImage)
      ..writeByte(12)
      ..write(obj.budgetType)
      ..writeByte(13)
      ..write(obj.travelCompanion)
      ..writeByte(14)
      ..write(obj.itineraryDays)
      ..writeByte(15)
      ..write(obj.hotelRecommendations)
      ..writeByte(16)
      ..write(obj.flightRecommendations);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TripAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

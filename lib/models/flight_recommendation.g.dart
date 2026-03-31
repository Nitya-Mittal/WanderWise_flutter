// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flight_recommendation.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FlightRecommendationAdapter extends TypeAdapter<FlightRecommendation> {
  @override
  final int typeId = 7;

  @override
  FlightRecommendation read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FlightRecommendation(
      id: fields[0] as String,
      airline: fields[1] as String,
      departureAirport: fields[2] as String,
      arrivalAirport: fields[3] as String,
      departureTime: fields[4] as DateTime,
      arrivalTime: fields[5] as DateTime,
      price: fields[6] as double,
      stops: fields[7] as int,
      duration: fields[8] as String,
      budgetType: fields[9] as String,
      bookingUrl: fields[10] as String,
    );
  }

  @override
  void write(BinaryWriter writer, FlightRecommendation obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.airline)
      ..writeByte(2)
      ..write(obj.departureAirport)
      ..writeByte(3)
      ..write(obj.arrivalAirport)
      ..writeByte(4)
      ..write(obj.departureTime)
      ..writeByte(5)
      ..write(obj.arrivalTime)
      ..writeByte(6)
      ..write(obj.price)
      ..writeByte(7)
      ..write(obj.stops)
      ..writeByte(8)
      ..write(obj.duration)
      ..writeByte(9)
      ..write(obj.budgetType)
      ..writeByte(10)
      ..write(obj.bookingUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FlightRecommendationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hotel_recommendation.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HotelRecommendationAdapter extends TypeAdapter<HotelRecommendation> {
  @override
  final int typeId = 6;

  @override
  HotelRecommendation read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HotelRecommendation(
      id: fields[0] as String,
      name: fields[1] as String,
      location: fields[2] as String,
      rating: fields[3] as double,
      stars: fields[4] as int,
      pricePerNight: fields[5] as double,
      amenities: (fields[6] as List).cast<String>(),
      imageUrl: fields[7] as String,
      budgetType: fields[8] as String,
      bookingUrl: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, HotelRecommendation obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.location)
      ..writeByte(3)
      ..write(obj.rating)
      ..writeByte(4)
      ..write(obj.stars)
      ..writeByte(5)
      ..write(obj.pricePerNight)
      ..writeByte(6)
      ..write(obj.amenities)
      ..writeByte(7)
      ..write(obj.imageUrl)
      ..writeByte(8)
      ..write(obj.budgetType)
      ..writeByte(9)
      ..write(obj.bookingUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HotelRecommendationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

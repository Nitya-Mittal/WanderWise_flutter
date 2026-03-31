import 'package:hive/hive.dart';

part 'hotel_recommendation.g.dart';

@HiveType(typeId: 6)
class HotelRecommendation {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String location;

  @HiveField(3)
  final double rating;

  @HiveField(4)
  final int stars;

  @HiveField(5)
  final double pricePerNight;

  @HiveField(6)
  final List<String> amenities;

  @HiveField(7)
  final String imageUrl;

  @HiveField(8)
  final String budgetType; // cheap, moderate, luxury

  @HiveField(9)
  final String bookingUrl;

  HotelRecommendation({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.stars,
    required this.pricePerNight,
    required this.amenities,
    required this.imageUrl,
    required this.budgetType,
    required this.bookingUrl,
  });
}

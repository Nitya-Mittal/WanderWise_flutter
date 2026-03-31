import 'package:hive/hive.dart';

part 'flight_recommendation.g.dart';

@HiveType(typeId: 7)
class FlightRecommendation {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String airline;

  @HiveField(2)
  final String departureAirport;

  @HiveField(3)
  final String arrivalAirport;

  @HiveField(4)
  final DateTime departureTime;

  @HiveField(5)
  final DateTime arrivalTime;

  @HiveField(6)
  final double price;

  @HiveField(7)
  final int stops;

  @HiveField(8)
  final String duration; // e.g., "2h 30m"

  @HiveField(9)
  final String budgetType; // cheap, moderate, luxury

  @HiveField(10)
  final String bookingUrl;

  FlightRecommendation({
    required this.id,
    required this.airline,
    required this.departureAirport,
    required this.arrivalAirport,
    required this.departureTime,
    required this.arrivalTime,
    required this.price,
    required this.stops,
    required this.duration,
    required this.budgetType,
    required this.bookingUrl,
  });
}

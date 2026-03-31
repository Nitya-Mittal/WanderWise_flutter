import 'package:hive/hive.dart';

part 'itinerary_day.g.dart';

@HiveType(typeId: 5)
class ItineraryDay {
  @HiveField(0)
  final int dayNumber;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final List<String> activities;

  @HiveField(4)
  final String theme; // Morning, Afternoon, Evening activities theme

  @HiveField(5)
  final List<String> estimatedCosts; // Morning meal: $15, etc.

  ItineraryDay({
    required this.dayNumber,
    required this.title,
    required this.description,
    required this.activities,
    this.theme = 'Exploration',
    this.estimatedCosts = const [],
  });

  String get displayDay => 'Day $dayNumber';

  ItineraryDay copyWith({
    int? dayNumber,
    String? title,
    String? description,
    List<String>? activities,
    String? theme,
    List<String>? estimatedCosts,
  }) {
    return ItineraryDay(
      dayNumber: dayNumber ?? this.dayNumber,
      title: title ?? this.title,
      description: description ?? this.description,
      activities: activities ?? this.activities,
      theme: theme ?? this.theme,
      estimatedCosts: estimatedCosts ?? this.estimatedCosts,
    );
  }
}

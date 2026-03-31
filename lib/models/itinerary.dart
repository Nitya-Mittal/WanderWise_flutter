import 'package:hive/hive.dart';

part 'itinerary.g.dart';

@HiveType(typeId: 2)
class ItineraryItem {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String tripId;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String description;

  @HiveField(4)
  final DateTime dateTime;

  @HiveField(5)
  final String location;

  @HiveField(6)
  final double? latitude;

  @HiveField(7)
  final double? longitude;

  @HiveField(8)
  final String type; // Activity, Accommodation, Transport, Meal, other

  @HiveField(9)
  final bool isCompleted;

  @HiveField(10)
  final String? notes;

  ItineraryItem({
    required this.id,
    required this.tripId,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.location,
    this.latitude,
    this.longitude,
    required this.type,
    this.isCompleted = false,
    this.notes,
  });

  ItineraryItem copyWith({
    String? id,
    String? tripId,
    String? title,
    String? description,
    DateTime? dateTime,
    String? location,
    double? latitude,
    double? longitude,
    String? type,
    bool? isCompleted,
    String? notes,
  }) {
    return ItineraryItem(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      type: type ?? this.type,
      isCompleted: isCompleted ?? this.isCompleted,
      notes: notes ?? this.notes,
    );
  }
}

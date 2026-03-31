import 'package:hive/hive.dart';

part 'location.g.dart';

@HiveType(typeId: 3)
class Location {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final double latitude;

  @HiveField(3)
  final double longitude;

  @HiveField(4)
  final String? address;

  @HiveField(5)
  final String? description;

  @HiveField(6)
  final String? imageUrl;

  Location({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.address,
    this.description,
    this.imageUrl,
  });

  Location copyWith({
    String? id,
    String? name,
    double? latitude,
    double? longitude,
    String? address,
    String? description,
    String? imageUrl,
  }) {
    return Location(
      id: id ?? this.id,
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

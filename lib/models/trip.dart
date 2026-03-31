import 'package:hive/hive.dart';
import 'expense.dart';
import 'itinerary_day.dart';
import 'hotel_recommendation.dart';
import 'flight_recommendation.dart';

part 'trip.g.dart';

@HiveType(typeId: 0)
class Trip {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final DateTime startDate;

  @HiveField(4)
  final DateTime endDate;

  @HiveField(5)
  final double budget;

  @HiveField(6)
  final String destination;

  @HiveField(7)
  final double latitude;

  @HiveField(8)
  final double longitude;

  @HiveField(9)
  final List<Expense> expenses;

  @HiveField(10)
  final DateTime createdAt;

  @HiveField(11)
  final String coverImage; // URL or path

  @HiveField(12)
  final String budgetType; // cheap, moderate, luxury

  @HiveField(13)
  final String travelCompanion; // solo, partner, family, friends, group

  @HiveField(14)
  final List<ItineraryDay> itineraryDays;

  @HiveField(15)
  final List<HotelRecommendation> hotelRecommendations;

  @HiveField(16)
  final List<FlightRecommendation> flightRecommendations;

  Trip({
    required this.id,
    required this.title,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.budget,
    required this.destination,
    required this.latitude,
    required this.longitude,
    this.expenses = const [],
    required this.createdAt,
    this.coverImage = '',
    this.budgetType = 'moderate',
    this.travelCompanion = 'solo',
    this.itineraryDays = const [],
    this.hotelRecommendations = const [],
    this.flightRecommendations = const [],
  });

  // Calculate remaining budget
  double get remainingBudget {
    double totalExpenses = expenses.fold(0, (sum, expense) => sum + expense.amount);
    return budget - totalExpenses;
  }

  // Calculate total expenses
  double get totalExpenses {
    return expenses.fold(0, (sum, expense) => sum + expense.amount);
  }

  // Get trip duration in days
  int get durationInDays {
    return endDate.difference(startDate).inDays + 1;
  }

  // Budget spent percentage
  double get budgetPercentage {
    if (budget == 0) return 0;
    return (totalExpenses / budget) * 100;
  }

  // Check if trip is active
  bool get isActive {
    DateTime now = DateTime.now();
    return now.isAfter(startDate) && now.isBefore(endDate);
  }

  // Check if trip is completed
  bool get isCompleted {
    return DateTime.now().isAfter(endDate);
  }

  // Check if trip is upcoming
  bool get isUpcoming {
    return DateTime.now().isBefore(startDate);
  }

  Trip copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? startDate,
    DateTime? endDate,
    double? budget,
    String? destination,
    double? latitude,
    double? longitude,
    List<Expense>? expenses,
    DateTime? createdAt,
    String? coverImage,
    String? budgetType,
    String? travelCompanion,
    List<ItineraryDay>? itineraryDays,
    List<HotelRecommendation>? hotelRecommendations,
    List<FlightRecommendation>? flightRecommendations,
  }) {
    return Trip(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      budget: budget ?? this.budget,
      destination: destination ?? this.destination,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      expenses: expenses ?? this.expenses,
      createdAt: createdAt ?? this.createdAt,
      coverImage: coverImage ?? this.coverImage,
      budgetType: budgetType ?? this.budgetType,
      travelCompanion: travelCompanion ?? this.travelCompanion,
      itineraryDays: itineraryDays ?? this.itineraryDays,
      hotelRecommendations: hotelRecommendations ?? this.hotelRecommendations,
      flightRecommendations: flightRecommendations ?? this.flightRecommendations,
    );
  }

  @override
  String toString() {
    return 'Trip(id: $id, title: $title, destination: $destination, budget: $budget)';
  }
}

import 'package:hive/hive.dart';
import '../models/index.dart';

class DatabaseService {
  static const String tripsBox = 'trips';
  static const String expensesBox = 'expenses';
  static const String itineraryBox = 'itinerary';
  static const String locationsBox = 'locations';

  // Initialize Hive and register adapters
  static Future<void> init() async {
    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TripAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(ExpenseAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(ItineraryItemAdapter());
    }
    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(LocationAdapter());
    }
    if (!Hive.isAdapterRegistered(5)) {
      Hive.registerAdapter(ItineraryDayAdapter());
    }
    if (!Hive.isAdapterRegistered(6)) {
      Hive.registerAdapter(HotelRecommendationAdapter());
    }
    if (!Hive.isAdapterRegistered(7)) {
      Hive.registerAdapter(FlightRecommendationAdapter());
    }

    // Open boxes
    await Hive.openBox<Trip>(tripsBox);
    await Hive.openBox<Expense>(expensesBox);
    await Hive.openBox<ItineraryItem>(itineraryBox);
    await Hive.openBox<Location>(locationsBox);
  }

  // Trip Operations
  static Future<void> addTrip(Trip trip) async {
    final box = Hive.box<Trip>(tripsBox);
    await box.put(trip.id, trip);
  }

  static Future<void> updateTrip(Trip trip) async {
    final box = Hive.box<Trip>(tripsBox);
    await box.put(trip.id, trip);
  }

  static Future<void> deleteTrip(String tripId) async {
    final box = Hive.box<Trip>(tripsBox);
    await box.delete(tripId);
  }

  static List<Trip> getAllTrips() {
    final box = Hive.box<Trip>(tripsBox);
    return box.values.toList();
  }

  static Trip? getTrip(String tripId) {
    final box = Hive.box<Trip>(tripsBox);
    return box.get(tripId);
  }

  // Expense Operations
  static Future<void> addExpense(Expense expense) async {
    final box = Hive.box<Expense>(expensesBox);
    await box.put(expense.id, expense);
  }

  static Future<void> updateExpense(Expense expense) async {
    final box = Hive.box<Expense>(expensesBox);
    await box.put(expense.id, expense);
  }

  static Future<void> deleteExpense(String expenseId) async {
    final box = Hive.box<Expense>(expensesBox);
    await box.delete(expenseId);
  }

  static List<Expense> getExpensesByTrip(String tripId) {
    final box = Hive.box<Expense>(expensesBox);
    return box.values.where((e) => e.tripId == tripId).toList();
  }

  static List<Expense> getAllExpenses() {
    final box = Hive.box<Expense>(expensesBox);
    return box.values.toList();
  }

  // Itinerary Operations
  static Future<void> addItineraryItem(ItineraryItem item) async {
    final box = Hive.box<ItineraryItem>(itineraryBox);
    await box.put(item.id, item);
  }

  static Future<void> updateItineraryItem(ItineraryItem item) async {
    final box = Hive.box<ItineraryItem>(itineraryBox);
    await box.put(item.id, item);
  }

  static Future<void> deleteItineraryItem(String itemId) async {
    final box = Hive.box<ItineraryItem>(itineraryBox);
    await box.delete(itemId);
  }

  static List<ItineraryItem> getItineraryByTrip(String tripId) {
    final box = Hive.box<ItineraryItem>(itineraryBox);
    final items = box.values.where((item) => item.tripId == tripId).toList();
    items.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return items;
  }

  // Location Operations
  static Future<void> addLocation(Location location) async {
    final box = Hive.box<Location>(locationsBox);
    await box.put(location.id, location);
  }

  static Future<void> deleteLocation(String locationId) async {
    final box = Hive.box<Location>(locationsBox);
    await box.delete(locationId);
  }

  static List<Location> getAllLocations() {
    final box = Hive.box<Location>(locationsBox);
    return box.values.toList();
  }

  // Clear all data
  static Future<void> clearAll() async {
    await Hive.deleteBoxFromDisk(tripsBox);
    await Hive.deleteBoxFromDisk(expensesBox);
    await Hive.deleteBoxFromDisk(itineraryBox);
    await Hive.deleteBoxFromDisk(locationsBox);
  }
}

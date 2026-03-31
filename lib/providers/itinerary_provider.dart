import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/index.dart';
import '../services/database_service.dart';

class ItineraryProvider extends ChangeNotifier {
  List<ItineraryItem> _itineraryItems = [];
  bool _isLoading = false;

  // Getters
  List<ItineraryItem> get itineraryItems => _itineraryItems;
  bool get isLoading => _isLoading;

  // Load itinerary for specific trip
  Future<void> loadTripItinerary(String tripId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _itineraryItems = DatabaseService.getItineraryByTrip(tripId);
    } catch (e) {
      print('Error loading itinerary: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add itinerary item
  Future<void> addItineraryItem(ItineraryItem item) async {
    try {
      final newItem = item.copyWith(id: const Uuid().v4());
      await DatabaseService.addItineraryItem(newItem);
      _itineraryItems.add(newItem);
      _itineraryItems.sort((a, b) => a.dateTime.compareTo(b.dateTime));
      notifyListeners();
    } catch (e) {
      print('Error adding itinerary item: $e');
      rethrow;
    }
  }

  // Update itinerary item
  Future<void> updateItineraryItem(ItineraryItem item) async {
    try {
      await DatabaseService.updateItineraryItem(item);
      final index = _itineraryItems.indexWhere((i) => i.id == item.id);
      if (index != -1) {
        _itineraryItems[index] = item;
      }
      _itineraryItems.sort((a, b) => a.dateTime.compareTo(b.dateTime));
      notifyListeners();
    } catch (e) {
      print('Error updating itinerary item: $e');
      rethrow;
    }
  }

  // Delete itinerary item
  Future<void> deleteItineraryItem(String itemId) async {
    try {
      await DatabaseService.deleteItineraryItem(itemId);
      _itineraryItems.removeWhere((i) => i.id == itemId);
      notifyListeners();
    } catch (e) {
      print('Error deleting itinerary item: $e');
      rethrow;
    }
  }

  // Get items for a specific date
  List<ItineraryItem> getItemsForDate(DateTime date) {
    return _itineraryItems
        .where((item) =>
            item.dateTime.year == date.year &&
            item.dateTime.month == date.month &&
            item.dateTime.day == date.day)
        .toList();
  }

  // Mark item as completed
  Future<void> toggleItemCompletion(ItineraryItem item) async {
    final updatedItem = item.copyWith(isCompleted: !item.isCompleted);
    await updateItineraryItem(updatedItem);
  }
}

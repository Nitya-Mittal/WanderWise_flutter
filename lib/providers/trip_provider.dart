import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/index.dart';
import '../services/database_service.dart';

class TripProvider extends ChangeNotifier {
  List<Trip> _trips = [];
  Trip? _selectedTrip;
  bool _isLoading = false;

  // Getters
  List<Trip> get trips => _trips;
  Trip? get selectedTrip => _selectedTrip;
  bool get isLoading => _isLoading;

  List<Trip> get upcomingTrips {
    return _trips.where((trip) => trip.isUpcoming).toList()
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
  }

  List<Trip> get activeTrips {
    return _trips.where((trip) => trip.isActive).toList();
  }

  List<Trip> get completedTrips {
    return _trips.where((trip) => trip.isCompleted).toList()
      ..sort((a, b) => b.endDate.compareTo(a.endDate));
  }

  // Initialize trips from database
  Future<void> loadTrips() async {
    _isLoading = true;
    notifyListeners();

    try {
      _trips = DatabaseService.getAllTrips();
    } catch (e) {
      print('Error loading trips: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add new trip
  Future<void> addTrip(Trip trip) async {
    try {
      final newTrip = trip.copyWith(id: const Uuid().v4());
      await DatabaseService.addTrip(newTrip);
      _trips.add(newTrip);
      notifyListeners();
    } catch (e) {
      print('Error adding trip: $e');
      rethrow;
    }
  }

  // Update trip
  Future<void> updateTrip(Trip trip) async {
    try {
      await DatabaseService.updateTrip(trip);
      final index = _trips.indexWhere((t) => t.id == trip.id);
      if (index != -1) {
        _trips[index] = trip;
      }
      if (_selectedTrip?.id == trip.id) {
        _selectedTrip = trip;
      }
      notifyListeners();
    } catch (e) {
      print('Error updating trip: $e');
      rethrow;
    }
  }

  // Delete trip
  Future<void> deleteTrip(String tripId) async {
    try {
      await DatabaseService.deleteTrip(tripId);
      _trips.removeWhere((t) => t.id == tripId);
      if (_selectedTrip?.id == tripId) {
        _selectedTrip = null;
      }
      notifyListeners();
    } catch (e) {
      print('Error deleting trip: $e');
      rethrow;
    }
  }

  // Select trip
  void selectTrip(Trip trip) {
    _selectedTrip = trip;
    notifyListeners();
  }

  // Clear selection
  void clearSelection() {
    _selectedTrip = null;
    notifyListeners();
  }
}

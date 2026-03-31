import 'package:geolocator/geolocator.dart';

class LocationService {
  static final LocationService _instance = LocationService._internal();

  factory LocationService() {
    return _instance;
  }

  LocationService._internal();

  // Check location permission
  static Future<LocationPermission> checkPermission() async {
    return await Geolocator.checkPermission();
  }

  // Request location permission
  static Future<LocationPermission> requestPermission() async {
    return await Geolocator.requestPermission();
  }

  // Get current location
  static Future<Position> getCurrentLocation() async {
    final permission = await checkPermission();

    if (permission == LocationPermission.denied) {
      final result = await requestPermission();
      if (result == LocationPermission.denied) {
        throw Exception('Location permission denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permission denied forever. Open app settings');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  // Get distance between two coordinates
  static Future<double> getDistance(double startLat, double startLng, double endLat, double endLng) async {
    return await Geolocator.distanceBetween(startLat, startLng, endLat, endLng);
  }

  // Calculate distance in km
  static double distanceInKm(double meters) {
    return meters / 1000;
  }
}

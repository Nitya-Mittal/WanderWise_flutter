import '../models/hotel_recommendation.dart';
import '../models/flight_recommendation.dart';
import '../config/api_keys.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RecommendationService {
  static const uuid = Uuid();

  /// Get hotel recommendations - currently using mock data
  /// Can be upgraded to use real APIs like Amadeus, Hotels.com, etc.
  static Future<List<HotelRecommendation>> getHotelRecommendations({
    required String destination,
    required String budgetType,
    required int nights,
  }) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    final hotels = _getMockHotels(destination, budgetType, nights);
    return hotels;
  }

  /// Get flight recommendations - mock data
  /// Can be upgraded with Skyscanner, Amadeus, or Google Flights API
  static Future<List<FlightRecommendation>> getFlightRecommendations({
    required String departureCity,
    required String arrivalCity,
    required DateTime departureDate,
    required DateTime returnDate,
    required String budgetType,
  }) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    final flights = _getMockFlights(departureCity, arrivalCity, departureDate, returnDate, budgetType);
    return flights;
  }

  /// Get location coordinates using Google Maps Geocoding API
  static Future<Map<String, double>> getLocationCoordinates(String destination) async {
    try {
      final response = await http.get(
        Uri.parse(
          '${ApiKeys.googleMapsGeocodeEndpoint}?address=$destination&key=${ApiKeys.googleMapsApiKey}',
        ),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['results'] != null && (data['results'] as List).isNotEmpty) {
          final location = data['results'][0]['geometry']['location'];
          return {
            'latitude': location['lat'].toDouble(),
            'longitude': location['lng'].toDouble(),
          };
        }
      }
    } catch (e) {
      print('Error fetching location coordinates: $e');
    }
    
    // Return default coordinates if API fails
    return {'latitude': 0.0, 'longitude': 0.0};
  }

  static List<HotelRecommendation> _getMockHotels(String destination, String budgetType, int nights) {
    final hotelData = {
      'Paris': [
        {
          'name': 'Le Petit Marais Hotel',
          'rating': 4.5,
          'stars': 3,
          'priceNight': 80.0,
          'type': 'cheap',
        },
        {
          'name': 'Hotel Le Marais Paris',
          'rating': 4.7,
          'stars': 4,
          'priceNight': 150.0,
          'type': 'moderate',
        },
        {
          'name': 'Plaza Athénée',
          'rating': 4.9,
          'stars': 5,
          'priceNight': 350.0,
          'type': 'luxury',
        },
      ],
      'Tokyo': [
        {
          'name': 'Capsule Hotel Shinjuku',
          'rating': 4.2,
          'stars': 2,
          'priceNight': 50.0,
          'type': 'cheap',
        },
        {
          'name': 'Hotel Gracery Shinjuku',
          'rating': 4.6,
          'stars': 4,
          'priceNight': 120.0,
          'type': 'moderate',
        },
        {
          'name': 'Park Hyatt Tokyo',
          'rating': 4.8,
          'stars': 5,
          'priceNight': 400.0,
          'type': 'luxury',
        },
      ],
      'New York': [
        {
          'name': 'Pod Hotel New York',
          'rating': 4.1,
          'stars': 2,
          'priceNight': 100.0,
          'type': 'cheap',
        },
        {
          'name': 'The Lowell',
          'rating': 4.7,
          'stars': 4,
          'priceNight': 280.0,
          'type': 'moderate',
        },
        {
          'name': 'The Plaza Hotel',
          'rating': 4.9,
          'stars': 5,
          'priceNight': 450.0,
          'type': 'luxury',
        },
      ],
    };

    final cities = hotelData[destination] ?? hotelData['Paris']!;
    final filtered = cities.where((h) {
      if (budgetType == 'cheap') return h['type'] == 'cheap';
      if (budgetType == 'luxury') return h['type'] == 'luxury';
      return h['type'] == 'moderate';
    }).toList();

    return filtered.map((h) {
      final totalPrice = (h['priceNight'] as double) * nights;
      return HotelRecommendation(
        id: uuid.v4(),
        name: h['name'] as String,
        location: destination,
        rating: h['rating'] as double,
        stars: h['stars'] as int,
        pricePerNight: h['priceNight'] as double,
        amenities: _getAmenities(h['type'] as String),
        imageUrl: _getHotelImage(destination, h['type'] as String),
        budgetType: h['type'] as String,
        bookingUrl: 'https://booking.com/search?q=${h['name']}+$destination',
      );
    }).toList();
  }

  static List<FlightRecommendation> _getMockFlights(
    String from,
    String to,
    DateTime departing,
    DateTime returning,
    String budgetType,
  ) {
    final airlines = [
      {'name': 'Budget Air', 'stops': 1, 'price': 280, 'type': 'cheap'},
      {'name': 'Standard Airlines', 'stops': 0, 'price': 450, 'type': 'moderate'},
      {'name': 'Premium Airways', 'stops': 0, 'price': 750, 'type': 'luxury'},
    ];

    final filtered = airlines.where((a) {
      if (budgetType == 'cheap') return a['type'] == 'cheap';
      if (budgetType == 'luxury') return a['type'] == 'luxury';
      return a['type'] == 'moderate';
    }).toList();

    return filtered.map((a) {
      final departTime = departing.add(Duration(hours: (a['stops'] as int) + 2));
      return FlightRecommendation(
        id: uuid.v4(),
        airline: a['name'] as String,
        departureAirport: _getAirportCode(from),
        arrivalAirport: _getAirportCode(to),
        departureTime: departTime,
        arrivalTime: departTime.add(Duration(hours: 8 + ((a['stops'] as int) * 2))),
        price: (a['price'] as int).toDouble(),
        stops: a['stops'] as int,
        duration: '${8 + ((a['stops'] as int) * 2)}h ${30 * (a['stops'] as int)}m',
        budgetType: a['type'] as String,
        bookingUrl: 'https://skyscanner.com/transport/flights/$from/$to/$departing',
      );
    }).toList();
  }

  static List<String> _getAmenities(String type) {
    if (type == 'cheap') {
      return ['WiFi', 'Basic Room', 'Shared Bathroom'];
    } else if (type == 'luxury') {
      return ['5-Star Service', 'Spa', 'Fine Dining', 'Concierge', 'Premium WiFi', 'Luxury Bedding'];
    } else {
      return ['WiFi', 'AC', 'Restaurant', 'Fitness Center', 'Business Center'];
    }
  }

  static String _getHotelImage(String destination, String type) {
    // Return Unsplash URLs for hotels
    const baseUrl = 'https://images.unsplash.com/photo-';
    final images = {
      'cheap': '1566073771259-022eeb440cf0?w=500&h=400&fit=crop',
      'moderate': '1495521821757-a1efb6729352?w=500&h=400&fit=crop',
      'luxury': '1631049307038-da8ec9d7b12c?w=500&h=400&fit=crop',
    };
    return baseUrl + (images[type] ?? images['moderate']!);
  }

  static String _getAirportCode(String city) {
    final codes = {
      'Paris': 'CDG',
      'Tokyo': 'NRT',
      'New York': 'JFK',
      'Barcelona': 'BCN',
      'Dubai': 'DXB',
      'London': 'LHR',
      'Sydney': 'SYD',
      'Bali': 'DPS',
    };
    return codes[city] ?? 'XXX';
  }
}

// Popular destinations data
class Destination {
  final String id;
  final String name;
  final String country;
  final double latitude;
  final double longitude;
  final String imageUrl;
  final String description;
  final List<String> attractions;

  Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.imageUrl,
    required this.description,
    required this.attractions,
  });
}

// Mock destinations database
final List<Destination> popularDestinations = [
  Destination(
    id: '1',
    name: 'Paris',
    country: 'France',
    latitude: 48.8566,
    longitude: 2.3522,
    imageUrl: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=500&h=500&fit=crop',
    description: 'The City of Light, known for its iconic Eiffel Tower and romantic atmosphere',
    attractions: ['Eiffel Tower', 'Louvre Museum', 'Notre-Dame', 'Arc de Triomphe'],
  ),
  Destination(
    id: '2',
    name: 'Tokyo',
    country: 'Japan',
    latitude: 35.6762,
    longitude: 139.6503,
    imageUrl: 'https://images.unsplash.com/photo-1540959375944-7049f642e9cc?w=500&h=500&fit=crop',
    description: 'A vibrant metropolis blending ancient temples with modern technology',
    attractions: ['Senso-ji Temple', 'Tokyo Tower', 'Shibuya Crossing', 'Meiji Shrine'],
  ),
  Destination(
    id: '3',
    name: 'New York',
    country: 'USA',
    latitude: 40.7128,
    longitude: -74.0060,
    imageUrl: 'https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?w=500&h=500&fit=crop',
    description: 'The city that never sleeps with iconic skyscrapers and diverse culture',
    attractions: ['Statue of Liberty', 'Central Park', 'Times Square', 'Empire State Building'],
  ),
  Destination(
    id: '4',
    name: 'Barcelona',
    country: 'Spain',
    latitude: 41.3874,
    longitude: 2.1686,
    imageUrl: 'https://images.unsplash.com/photo-1583422409516-2895a77f3df8?w=500&h=500&fit=crop',
    description: 'Gaudí\'s architectural masterpieces and Mediterranean charm',
    attractions: ['Sagrada Familia', 'Park Güell', 'Gothic Quarter', 'Barcelona Beach'],
  ),
  Destination(
    id: '5',
    name: 'Dubai',
    country: 'UAE',
    latitude: 25.2048,
    longitude: 55.2708,
    imageUrl: 'https://images.unsplash.com/photo-1505156868547-7b5dc52642e0?w=500&h=500&fit=crop',
    description: 'Luxury shopping, ultra-modern architecture, and desert adventures',
    attractions: ['Burj Khalifa', 'Dubai Mall', 'Palm Jumeirah', 'Desert Safari'],
  ),
  Destination(
    id: '6',
    name: 'London',
    country: 'UK',
    latitude: 51.5074,
    longitude: -0.1278,
    imageUrl: 'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?w=500&h=500&fit=crop',
    description: 'Historic landmarks and modern culture in Britain\'s capital',
    attractions: ['Big Ben', 'Tower of London', 'Buckingham Palace', 'London Bridge'],
  ),
  Destination(
    id: '7',
    name: 'Sydney',
    country: 'Australia',
    latitude: -33.8688,
    longitude: 151.2093,
    imageUrl: 'https://images.unsplash.com/photo-1506973404872-a4fa06b746d8?w=500&h=500&fit=crop',
    description: 'Beautiful beaches and iconic opera house on the Australian coast',
    attractions: ['Sydney Opera House', 'Bondi Beach', 'Taronga Zoo', 'Harbour Bridge'],
  ),
  Destination(
    id: '8',
    name: 'Bali',
    country: 'Indonesia',
    latitude: -8.6705,
    longitude: 115.2126,
    imageUrl: 'https://images.unsplash.com/photo-1504681869696-d977214a3160?w=500&h=500&fit=crop',
    description: 'Tropical paradise with temples, beaches, and rice terraces',
    attractions: ['Tanah Lot Temple', 'Ubud Rice Terraces', 'Seminyak Beach', 'Mount Batur'],
  ),
];

// Search destinations
List<Destination> searchDestinations(String query) {
  if (query.isEmpty) return popularDestinations;
  return popularDestinations
      .where((d) => d.name.toLowerCase().contains(query.toLowerCase()) || 
                   d.country.toLowerCase().contains(query.toLowerCase()))
      .toList();
}

// Get destination by ID
Destination? getDestinationById(String id) {
  try {
    return popularDestinations.firstWhere((d) => d.id == id);
  } catch (e) {
    return null;
  }
}

import 'package:flutter/material.dart';
import '../models/index.dart';
import '../utils/app_theme.dart';
import 'package:intl/intl.dart';

class TripRecommendationsScreen extends StatelessWidget {
  final Trip trip;

  const TripRecommendationsScreen({Key? key, required this.trip}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Trip Recommendations'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Itinerary', icon: Icon(Icons.schedule)),
              Tab(text: 'Hotels', icon: Icon(Icons.hotel)),
              Tab(text: 'Flights', icon: Icon(Icons.flight)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildItineraryTab(),
            _buildHotelsTab(),
            _buildFlightsTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildItineraryTab() {
    if (trip.itineraryDays.isEmpty) {
      return const Center(child: Text('No itinerary generated'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: trip.itineraryDays.length,
      itemBuilder: (context, index) {
        final day = trip.itineraryDays[index];
        return _buildItineraryCard(day);
      },
    );
  }

  Widget _buildItineraryCard(ItineraryDay day) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    day.displayDay,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    day.title,
                    style: const TextStyle(fontSize: AppFontSize.lg, fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              day.description,
              style: const TextStyle(color: AppColors.textSecondary, height: 1.5),
            ),
            if (day.activities.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              const Text(
                'Activities:',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: AppFontSize.sm),
              ),
              const SizedBox(height: AppSpacing.sm),
              ...day.activities.map((activity) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, size: 16, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Expanded(child: Text(activity, style: const TextStyle(fontSize: AppFontSize.sm))),
                    ],
                  ),
                );
              }).toList(),
            ],
            if (day.estimatedCosts.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: day.estimatedCosts.map((cost) {
                    return Text(
                      cost,
                      style: const TextStyle(fontSize: AppFontSize.xs, fontWeight: FontWeight.w500),
                    );
                  }).toList(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHotelsTab() {
    if (trip.hotelRecommendations.isEmpty) {
      return const Center(child: Text('No hotel recommendations available'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: trip.hotelRecommendations.length,
      itemBuilder: (context, index) {
        final hotel = trip.hotelRecommendations[index];
        return _buildHotelCard(hotel);
      },
    );
  }

  Widget _buildHotelCard(HotelRecommendation hotel) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(AppRadius.md),
              topRight: Radius.circular(AppRadius.md),
            ),
            child: Image.network(
              hotel.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 200,
                color: AppColors.surfaceVariant,
                child: const Icon(Icons.image_not_supported),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        hotel.name,
                        style: const TextStyle(fontSize: AppFontSize.lg, fontWeight: FontWeight.w600),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Row(
                      children: List.generate(
                        hotel.stars,
                        (i) => const Icon(Icons.star, size: 16, color: Colors.amber),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text(hotel.location, style: const TextStyle(fontSize: AppFontSize.sm, color: AppColors.textSecondary)),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star_half, size: 14, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text('${hotel.rating}', style: const TextStyle(fontSize: AppFontSize.sm)),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${hotel.pricePerNight.toStringAsFixed(0)}/night',
                      style: const TextStyle(fontSize: AppFontSize.lg, fontWeight: FontWeight.w600, color: AppColors.primary),
                    ),
                    ElevatedButton(
                      onPressed: () {}, // Would open booking URL
                      child: const Text('Book'),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: 8,
                  children: hotel.amenities.map((amenity) {
                    return Chip(
                      label: Text(amenity, style: const TextStyle(fontSize: AppFontSize.xs)),
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlightsTab() {
    if (trip.flightRecommendations.isEmpty) {
      return const Center(child: Text('No flight recommendations available'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: trip.flightRecommendations.length,
      itemBuilder: (context, index) {
        final flight = trip.flightRecommendations[index];
        return _buildFlightCard(flight);
      },
    );
  }

  Widget _buildFlightCard(FlightRecommendation flight) {
    final formatter = DateFormat('HH:mm');
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  flight.airline,
                  style: const TextStyle(fontSize: AppFontSize.md, fontWeight: FontWeight.w600),
                ),
                Text(
                  '\$${flight.price.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: AppFontSize.lg,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formatter.format(flight.departureTime),
                      style: const TextStyle(fontSize: AppFontSize.lg, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      flight.departureAirport,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.arrow_forward, color: AppColors.primary),
                    const SizedBox(height: 4),
                    Text(
                      flight.duration,
                      style: const TextStyle(fontSize: AppFontSize.xs, color: AppColors.textSecondary),
                    ),
                    if (flight.stops > 0)
                      Text(
                        '${flight.stops} stop${flight.stops > 1 ? 's' : ''}',
                        style: const TextStyle(fontSize: AppFontSize.xs, color: AppColors.textSecondary),
                      ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      formatter.format(flight.arrivalTime),
                      style: const TextStyle(fontSize: AppFontSize.lg, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      flight.arrivalAirport,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {}, // Would open booking URL
                child: const Text('Book Flight'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

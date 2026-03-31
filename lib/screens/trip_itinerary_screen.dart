import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/itinerary_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/itinerary_item.dart';
import 'add_itinerary_screen.dart';

class TripItineraryScreen extends StatelessWidget {
  const TripItineraryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<ItineraryProvider>(
        builder: (context, itineraryProvider, _) {
          if (itineraryProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (itineraryProvider.itineraryItems.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.schedule, size: 64, color: AppColors.textTertiary),
                  SizedBox(height: AppSpacing.md),
                  Text(
                    'No itinerary items yet',
                    style: TextStyle(fontSize: AppFontSize.lg, color: AppColors.textSecondary),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: itineraryProvider.itineraryItems.length,
            itemBuilder: (context, index) {
              final item = itineraryProvider.itineraryItems[index];
              return ItineraryItemWidget(
                item: item,
                onTap: () {
                  // Navigate to edit itinerary
                },
                onToggleComplete: () {
                  itineraryProvider.toggleItemCompletion(item);
                },
                onDelete: () {
                  itineraryProvider.deleteItineraryItem(item.id);
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddItineraryScreen()),
          );
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
    );
  }
}

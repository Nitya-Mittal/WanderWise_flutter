import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/trip_provider.dart';
import '../providers/expense_provider.dart';
import '../providers/itinerary_provider.dart';
import '../utils/app_theme.dart';
import '../utils/helpers.dart';
import 'trip_expenses_screen.dart';
import 'trip_itinerary_screen.dart';
import 'trip_budget_screen.dart';
import 'trip_recommendations_screen.dart';

class TripDetailScreen extends StatefulWidget {
  const TripDetailScreen({Key? key}) : super(key: key);

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final trip = context.read<TripProvider>().selectedTrip;
      if (trip != null) {
        context.read<ExpenseProvider>().loadTripExpenses(trip.id);
        context.read<ItineraryProvider>().loadTripItinerary(trip.id);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Details'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: _showDeleteDialog,
          ),
        ],
      ),
      body: Consumer<TripProvider>(
        builder: (context, tripProvider, _) {
          final trip = tripProvider.selectedTrip;
          if (trip == null) {
            return const Center(child: Text('Trip not found'));
          }

          return Column(
            children: [
              // Trip Header
              Container(
                color: AppColors.surface,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trip.title,
                      style: const TextStyle(
                        fontSize: AppFontSize.xxl,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 16, color: AppColors.textSecondary),
                        const SizedBox(width: 4),
                        Text(
                          trip.destination,
                          style: const TextStyle(
                            fontSize: AppFontSize.md,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 16, color: AppColors.textSecondary),
                        const SizedBox(width: 4),
                        Text(
                          DateTimeUtils.formatDateRange(trip.startDate, trip.endDate),
                          style: const TextStyle(
                            fontSize: AppFontSize.sm,
                            color: AppColors.textSecondary,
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
                            const Text('Budget', style: TextStyle(fontSize: AppFontSize.xs, color: AppColors.textTertiary)),
                            const SizedBox(height: 4),
                            Text(
                              NumberUtils.formatCurrency(trip.budget),
                              style: const TextStyle(fontSize: AppFontSize.lg, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Spent', style: TextStyle(fontSize: AppFontSize.xs, color: AppColors.textTertiary)),
                            const SizedBox(height: 4),
                            Text(
                              NumberUtils.formatCurrency(trip.totalExpenses),
                              style: const TextStyle(fontSize: AppFontSize.lg, fontWeight: FontWeight.w600, color: AppColors.primary),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Remaining', style: TextStyle(fontSize: AppFontSize.xs, color: AppColors.textTertiary)),
                            const SizedBox(height: 4),
                            Text(
                              NumberUtils.formatCurrency(trip.remainingBudget),
                              style: TextStyle(
                                fontSize: AppFontSize.lg,
                                fontWeight: FontWeight.w600,
                                color: trip.remainingBudget > 0 ? AppColors.success : AppColors.error,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Tabs
              TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Itinerary'),
                  Tab(text: 'Expenses'),
                  Tab(text: 'Budget'),
                  Tab(text: 'Recommendations'),
                ],
              ),
              // Tab Views
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    const TripItineraryScreen(),
                    const TripExpensesScreen(),
                    const TripBudgetScreen(),
                    TripRecommendationsScreen(trip: trip),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Trip'),
        content: const Text('Are you sure you want to delete this trip?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final trip = context.read<TripProvider>().selectedTrip;
              if (trip != null) {
                context.read<TripProvider>().deleteTrip(trip.id);
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Close screen
              }
            },
            child: const Text('Delete', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/index.dart';
import '../providers/trip_provider.dart';
import '../utils/app_theme.dart';
import '../utils/helpers.dart';
import '../widgets/index.dart';
import 'trip_detail_screen.dart';
import 'enhanced_add_trip_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TripProvider>().loadTrips();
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
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary,
                      AppColors.secondary,
                    ],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Travel Planner',
                        style: TextStyle(
                          fontSize: AppFontSize.xxxl,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      const Text(
                        'Plan your next adventure',
                        style: TextStyle(
                          fontSize: AppFontSize.md,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications, color: Colors.white),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.person, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),
        ],
        body: Column(
          children: [
            TabBar(
              controller: _tabController,
              indicatorColor: AppColors.primary,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textSecondary,
              tabs: const [
                Tab(text: 'Upcoming'),
                Tab(text: 'Active'),
                Tab(text: 'Completed'),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildTripsList(TripListType.upcoming),
                  _buildTripsList(TripListType.active),
                  _buildTripsList(TripListType.completed),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const EnhancedAddTripScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('New Trip'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  Widget _buildTripsList(TripListType type) {
    return Consumer<TripProvider>(
      builder: (context, tripProvider, _) {
        List<Trip> trips;
        switch (type) {
          case TripListType.upcoming:
            trips = tripProvider.upcomingTrips;
            break;
          case TripListType.active:
            trips = tripProvider.activeTrips;
            break;
          case TripListType.completed:
            trips = tripProvider.completedTrips;
            break;
        }

        if (tripProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (trips.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.flight_takeoff,
                  size: 64,
                  color: AppColors.textTertiary,
                ),
                const SizedBox(height: AppSpacing.md),
                const Text(
                  'No trips yet',
                  style: TextStyle(
                    fontSize: AppFontSize.lg,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                const Text(
                  'Create your first adventure',
                  style: TextStyle(
                    fontSize: AppFontSize.sm,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: trips.length,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          itemBuilder: (context, index) {
            final trip = trips[index];
            final statusColor = _getStatusColor(trip);
            return TripCard(
              title: trip.title,
              destination: trip.destination,
              dateRange: DateTimeUtils.formatDateRange(trip.startDate, trip.endDate),
              budget: trip.budget,
              remaining: trip.remainingBudget,
              statusColor: statusColor,
              onTap: () {
                context.read<TripProvider>().selectTrip(trip);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TripDetailScreen(),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Color _getStatusColor(Trip trip) {
    if (trip.isUpcoming) return AppColors.info;
    if (trip.isActive) return AppColors.success;
    return AppColors.textTertiary;
  }
}

enum TripListType { upcoming, active, completed }

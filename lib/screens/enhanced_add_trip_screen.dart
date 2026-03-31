import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/index.dart';
import '../providers/trip_provider.dart';
import '../utils/app_theme.dart';
import '../services/itinerary_generation_service.dart';
import '../services/recommendation_service.dart';

class EnhancedAddTripScreen extends StatefulWidget {
  const EnhancedAddTripScreen({Key? key}) : super(key: key);

  @override
  State<EnhancedAddTripScreen> createState() => _EnhancedAddTripScreenState();
}

class _EnhancedAddTripScreenState extends State<EnhancedAddTripScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _destinationController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _budgetController = TextEditingController();

  DateTime? _startDate;
  DateTime? _endDate;
  String _selectedBudgetType = 'moderate';
  String _selectedTravelCompanion = 'solo';
  bool _isLoading = false;
  int _currentStep = 0;

  @override
  void dispose() {
    _titleController.dispose();
    _destinationController.dispose();
    _descriptionController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plan Your Trip'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Stepper(
          currentStep: _currentStep,
          onStepContinue: _onStepContinue,
          onStepCancel: _onStepCancel,
          steps: [
            Step(
              title: const Text('Trip Details'),
              content: _buildTripDetailsStep(),
              isActive: _currentStep >= 0,
            ),
            Step(
              title: const Text('Travel Style'),
              content: _buildTravelStyleStep(),
              isActive: _currentStep >= 1,
            ),
            Step(
              title: const Text('Review & Create'),
              content: _buildReviewStep(),
              isActive: _currentStep >= 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTripDetailsStep() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          _buildTextField(_titleController, 'Trip Title', 'e.g., Summer Paris Getaway'),
          const SizedBox(height: AppSpacing.md),
          _buildTextField(_destinationController, 'Destination', 'Enter any worldwide destination'),
          const SizedBox(height: AppSpacing.md),
          _buildTextField(
            _descriptionController,
            'Trip Description',
            'What is this trip about?',
            maxLines: 3,
          ),
          const SizedBox(height: AppSpacing.md),
          _buildTextField(
            _budgetController,
            'Total Budget',
            'Enter total budget amount',
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppSpacing.md),
          _buildDateRangeSelector(),
        ],
      ),
    );
  }

  Widget _buildTravelStyleStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Budget Type',
          style: TextStyle(fontSize: AppFontSize.md, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: AppSpacing.md),
        _buildBudgetTypeSelector(),
        const SizedBox(height: AppSpacing.lg),
        const Text(
          'Who are you traveling with?',
          style: TextStyle(fontSize: AppFontSize.md, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: AppSpacing.md),
        _buildTravelCompanionSelector(),
      ],
    );
  }

  Widget _buildReviewStep() {
    if (_startDate == null || _endDate == null) {
      return const Center(child: Text('Please complete previous steps'));
    }

    final duration = _endDate!.difference(_startDate!).inDays + 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildReviewCard('Title', _titleController.text),
        _buildReviewCard('Destination', _destinationController.text),
        _buildReviewCard('Duration', '$duration days'),
        _buildReviewCard('Budget', '\$${_budgetController.text}'),
        _buildReviewCard('Budget Type', _getBudgetDisplayName(_selectedBudgetType)),
        _buildReviewCard('Travel Companion', _getTravelCompanionName(_selectedTravelCompanion)),
        const SizedBox(height: AppSpacing.lg),
        if (_isLoading)
          const Center(child: CircularProgressIndicator())
        else
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _submitTrip,
              child: const Text('Create Trip & Generate Itinerary'),
            ),
          ),
      ],
    );
  }

  Widget _buildBudgetTypeSelector() {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 0.9,
      children: [
        _buildBudgetOption('cheap', '💰', 'Budget'),
        _buildBudgetOption('moderate', '💳', 'Moderate'),
        _buildBudgetOption('luxury', '👑', 'Luxury'),
      ],
    );
  }

  Widget _buildBudgetOption(String value, String emoji, String label) {
    final isSelected = _selectedBudgetType == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedBudgetType = value),
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
            width: isSelected ? 3 : 1,
          ),
          borderRadius: BorderRadius.circular(AppRadius.md),
          color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildTravelCompanionSelector() {
    final companions = [
      ('solo', '🧑', 'Solo'),
      ('partner', '💑', 'Partner'),
      ('family', '👨‍👩‍👧‍👦', 'Family'),
      ('friends', '👥', 'Friends'),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.2,
      children: companions.map((c) {
        final isSelected = _selectedTravelCompanion == c.$1;
        return GestureDetector(
          onTap: () => setState(() => _selectedTravelCompanion = c.$1),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
                width: isSelected ? 3 : 1,
              ),
              borderRadius: BorderRadius.circular(AppRadius.md),
              color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(c.$2, style: const TextStyle(fontSize: 40)),
                const SizedBox(height: 8),
                Text(c.$3, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: AppFontSize.sm)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDateRangeSelector() {
    return Row(
      children: [
        Expanded(
          child: _buildDateField('Start Date', _startDate, () => _selectStartDate()),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _buildDateField('End Date', _endDate, () => _selectEndDate()),
        ),
      ],
    );
  }

  Widget _buildDateField(String label, DateTime? date, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.surfaceVariant),
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: AppFontSize.xs, color: AppColors.textTertiary),
            ),
            const SizedBox(height: 4),
            Text(
              date != null ? '${date.day}/${date.month}/${date.year}' : 'Select date',
              style: TextStyle(
                fontSize: AppFontSize.md,
                color: date != null ? AppColors.text : AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    String hint, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label, hintText: hint),
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return '$label is required';
        }
        return null;
      },
    );
  }

  Widget _buildReviewCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.surfaceVariant),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Future<void> _selectStartDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() => _startDate = date);
    }
  }

  Future<void> _selectEndDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _endDate ?? _startDate ?? DateTime.now(),
      firstDate: _startDate ?? DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() => _endDate = date);
    }
  }

  void _onStepContinue() {
    if (_currentStep < 2) {
      if (_currentStep == 0 && _formKey.currentState!.validate() && _startDate != null && _endDate != null) {
        setState(() => _currentStep += 1);
      } else if (_currentStep == 1) {
        setState(() => _currentStep += 1);
      }
    }
  }

  void _onStepCancel() {
    if (_currentStep > 0) {
      setState(() => _currentStep -= 1);
    }
  }

  Future<void> _submitTrip() async {
    if (!_formKey.currentState!.validate()) return;
    if (_startDate == null || _endDate == null) return;

    setState(() => _isLoading = true);

    try {
      final duration = _endDate!.difference(_startDate!).inDays + 1;

      // Generate AI itinerary using Gemini API
      final itineraryDays = await ItineraryGenerationService.generateItinerary(
        destination: _destinationController.text,
        numberOfDays: duration,
        budgetType: _selectedBudgetType,
        travelCompanion: _selectedTravelCompanion,
      );

      // Get recommendations
      final hotels = await RecommendationService.getHotelRecommendations(
        destination: _destinationController.text,
        budgetType: _selectedBudgetType,
        nights: duration - 1,
      );

      final flights = await RecommendationService.getFlightRecommendations(
        departureCity: 'Your City',
        arrivalCity: _destinationController.text,
        departureDate: _startDate!,
        returnDate: _endDate!,
        budgetType: _selectedBudgetType,
      );

      // Get coordinates for destination using Google Maps API
      final coordinates = await RecommendationService.getLocationCoordinates(
        _destinationController.text,
      );

      // Create trip
      final trip = Trip(
        id: '',
        title: _titleController.text,
        description: _descriptionController.text,
        destination: _destinationController.text,
        budget: double.parse(_budgetController.text),
        startDate: _startDate!,
        endDate: _endDate!,
        latitude: coordinates['latitude'] ?? 0.0,
        longitude: coordinates['longitude'] ?? 0.0,
        createdAt: DateTime.now(),
        budgetType: _selectedBudgetType,
        travelCompanion: _selectedTravelCompanion,
        itineraryDays: itineraryDays,
        hotelRecommendations: hotels,
        flightRecommendations: flights,
      );

      await context.read<TripProvider>().addTrip(trip);

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Trip created with AI itinerary and recommendations!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  String _getBudgetDisplayName(String type) {
    switch (type) {
      case 'cheap':
        return 'Budget-friendly';
      case 'luxury':
        return 'Luxury';
      default:
        return 'Moderate';
    }
  }

  String _getTravelCompanionName(String type) {
    switch (type) {
      case 'solo':
        return 'Solo Travel';
      case 'partner':
        return 'With Partner';
      case 'family':
        return 'Family Trip';
      case 'friends':
        return 'Friends';
      default:
        return 'Unknown';
    }
  }
}

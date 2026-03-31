const String foodIcon = '🍽️';
const String transportIcon = '🚗';
const String accommodationIcon = '🏨';
const String activitiesIcon = '🎯';
const String otherIcon = '📌';

// Get expense category icon
String getExpenseCategoryIcon(String category) {
  switch (category.toLowerCase()) {
    case 'food':
      return foodIcon;
    case 'transport':
      return transportIcon;
    case 'accommodation':
      return accommodationIcon;
    case 'activities':
      return activitiesIcon;
    default:
      return otherIcon;
  }
}

// Get itinerary type icon
String getItineraryTypeIcon(String type) {
  switch (type.toLowerCase()) {
    case 'activity':
      return '🎯';
    case 'accommodation':
      return '🏨';
    case 'transport':
      return '✈️';
    case 'meal':
      return '🍽️';
    default:
      return '📌';
  }
}

const List<String> expenseCategories = [
  'Food',
  'Transport',
  'Accommodation',
  'Activities',
  'Other',
];

const List<String> itineraryTypes = [
  'Activity',
  'Accommodation',
  'Transport',
  'Meal',
  'Other',
];

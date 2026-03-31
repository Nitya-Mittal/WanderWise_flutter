# Travel Planner App

A comprehensive Flutter travel planning application with budget tracking, itinerary management, and location services.

## Features

### 🌍 Trip Planning
- Create and manage multiple trips
- Set trip dates, destinations, and budgets
- Track trip status (Upcoming, Active, Completed)
- Beautiful trip cards with visual budget indicators

### 💰 Budget Management
- Set and track trip budgets
- Categorize expenses (Food, Transport, Accommodation, Activities, Other)
- Visual budget breakdown by category
- Real-time budget status and spending percentage

### 📋 Itinerary Management
- Create detailed daily itineraries
- Add activities, accommodations, transportation details
- Set specific times and locations for each activity
- Mark activities as completed
- Organize activities by date and type

### 📊 Analytics & Insights
- View spending patterns by category
- Budget tracking with visual progress indicators
- Expense history and categorization
- Real-time budget alerts

### 📱 Mobile-First Design
- Clean, modern UI with Material 3 design
- Responsive layouts
- Smooth animations and transitions
- Dark theme ready

## Project Structure

```
lib/
├── models/              # Data models (Trip, Expense, Itinerary, Location)
├── services/            # Business logic (Database, Location services)
├── providers/           # State management (Provider pattern)
├── screens/             # UI screens
├── widgets/             # Reusable UI components
├── utils/               # Themes, constants, helpers
└── main.dart           # Entry point
```

## Key Components

### Models
- **Trip**: Main trip entity with dates, budget, and location
- **Expense**: Expense tracking with categories and dates
- **ItineraryItem**: Daily schedule items with locations and types
- **Location**: Geographic location data

### Providers (State Management)
- **TripProvider**: Manages trip CRUD operations and filtering
- **ExpenseProvider**: Manages expenses grouped by trip and category
- **ItineraryProvider**: Manages itinerary items sorted by date

### Services
- **DatabaseService**: Hive-based local storage for all data
- **LocationService**: GPS and location-based services

### Screens
- **HomeScreen**: Dashboard with trip tabs
- **TripDetailScreen**: Trip details with sub-tabs
- **AddTripScreen**: Create new trips
- **TripExpensesScreen**: View and manage expenses
- **TripItineraryScreen**: View and manage itinerary
- **TripBudgetScreen**: Budget analytics and breakdown
- **AddExpenseScreen**: Add new expenses
- **AddItineraryScreen**: Add new itinerary items

## Dependencies

```yaml
# State Management
provider: ^6.0.0

# Local Storage
hive: ^2.2.0
hive_flutter: ^1.1.0

# Location Services
geolocator: ^9.0.0
google_maps_flutter: ^2.2.0

# UI/UX
flutter_staggered_animations: ^1.1.0
cached_network_image: ^3.2.0

# Utilities
intl: ^0.18.0
http: ^1.1.0
uuid: ^4.0.0
```

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / Xcode for emulators

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/travel_planner.git
   cd travel_planner
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**
   ```bash
   flutter pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## Setup Instructions

### Add UUID Package
The app requires UUID generation. Add this to `pubspec.yaml`:
```yaml
uuid: ^4.0.0
```

### Generate Hive Adapters
Before running the app, generate Hive type adapters:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Android Configuration
Add to `android/app/build.gradle`:
```gradle
minSdkVersion 21
```

### iOS Configuration
Update deployment target in `ios/Podfile`:
```ruby
post_install do |installer|
  installer.pods_project.targets.each do |target|
    flutter_additional_ios_build_settings(target)
    target.build_configurations.each do |config|
      config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] ||= [
        '$(inherited)',
        'PERMISSION_LOCATION=1',
      ]
    end
  end
end
```

## Configuration

### Google Maps API Key (Optional)
For location features, add your Google Maps API key:

**Android**: `android/app/src/main/AndroidManifest.xml`
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_API_KEY"/>
```

**iOS**: `ios/Runner/Info.plist`
```xml
<key>io.flutter.embedded_views_preview</key>
<true/>
<key>com.google.ios.maps.APIKey</key>
<string>YOUR_API_KEY</string>
```

### Location Permissions
Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

Add to `ios/Runner/Info.plist`:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs access to your location for trip planning.</string>
```

## Usage Examples

### Creating a Trip
```dart
final trip = Trip(
  id: const Uuid().v4(),
  title: 'Summer Vacation',
  destination: 'Paris',
  startDate: DateTime(2024, 6, 1),
  endDate: DateTime(2024, 6, 10),
  budget: 5000,
  latitude: 48.8566,
  longitude: 2.3522,
  createdAt: DateTime.now(),
);

context.read<TripProvider>().addTrip(trip);
```

### Adding an Expense
```dart
final expense = Expense(
  id: const Uuid().v4(),
  title: 'Eiffel Tower Tickets',
  category: 'Activities',
  amount: 25.50,
  date: DateTime.now(),
  tripId: trip.id,
);

context.read<ExpenseProvider>().addExpense(expense);
```

### Adding Itinerary Items
```dart
final itinerary = ItineraryItem(
  id: const Uuid().v4(),
  tripId: trip.id,
  title: 'Visit Eiffel Tower',
  description: 'Main attractions',
  dateTime: DateTime(2024, 6, 2, 10, 0),
  location: 'Paris',
  type: 'Activity',
);

context.read<ItineraryProvider>().addItineraryItem(itinerary);
```

## Architecture

The app follows **Clean Architecture** principles:
- **Models Layer**: Data structures and entities
- **Services Layer**: Business logic and data access
- **Provider Layer**: State management
- **Presentation Layer**: UI screens and widgets

## Future Enhancements

- [ ] Google Maps integration for trip visualization
- [ ] Real-time collaboration with family members
- [ ] Cloud sync with Firebase
- [ ] Advanced reporting and analytics
- [ ] Multiple currency support
- [ ] Offline support improvements
- [ ] Photo gallery for trips
- [ ] Weather forecasting
- [ ] Recommendations engine
- [ ] Social sharing features

## Contributing

Pull requests are welcome! For major changes, please open an issue first to discuss what you would like to change.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions, please open an issue on GitHub or contact the development team.

---

**Made with ❤️ for travel enthusiasts**

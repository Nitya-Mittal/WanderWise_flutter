import '../models/itinerary_day.dart';
import '../config/api_keys.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ItineraryGenerationService {
  // Using Google Gemini API with provided API key
  static const String apiEndpoint = ApiKeys.geminiEndpoint;

  /// Generate AI-powered itinerary for a trip using Gemini API
  static Future<List<ItineraryDay>> generateItinerary({
    required String destination,
    required int numberOfDays,
    required String budgetType,
    required String travelCompanion,
  }) async {
    try {
      final prompt = _buildPrompt(destination, numberOfDays, budgetType, travelCompanion);
      
      final response = await http.post(
        Uri.parse('${ApiKeys.geminiEndpoint}?key=${ApiKeys.geminiApiKey}'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ],
          'generationConfig': {
            'temperature': 0.7,
            'topK': 40,
            'topP': 0.95,
            'maxOutputTokens': 2048,
          }
        }),
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        try {
          final text = data['candidates'][0]['content']['parts'][0]['text'] as String;
          final parsed = _parseItinerary(text, numberOfDays);
          if (parsed.isNotEmpty) {
            return parsed;
          }
        } catch (e) {
          print('Error parsing AI response: $e, falling back to mock data');
        }
      } else {
        print('Gemini API error: ${response.statusCode} - ${response.body}');
      }
      
      // Fallback to mock itinerary if API fails
      return getMockItinerary(destination, numberOfDays);
    } catch (e) {
      print('Error generating itinerary: $e, using mock data');
      return getMockItinerary(destination, numberOfDays);
    }
  }

  static String _buildPrompt(
    String destination,
    int numberOfDays,
    String budgetType,
    String travelCompanion,
  ) {
    return '''Create a detailed $numberOfDays-day itinerary for a trip to $destination.
Travel style: $budgetType
Travel companion: $travelCompanion

Format the response as follows for each day:
DAY 1: [Morning-Afternoon-Evening activity/theme]
[3-4 sentence description of activities]
Estimated costs: [Breakfast: \$X, Lunch: \$Y, Dinner: \$Z]

Continue for all $numberOfDays days. Make the itinerary specific to the destination, budget-conscious based on budget type, and suitable for the travel companion type.
Include mix of attractions, restaurants, transportation tips, and cultural experiences.''';
  }

  static List<ItineraryDay> _parseItinerary(String text, int numberOfDays) {
    final days = <ItineraryDay>[];
    
    // Simple parsing logic - split by day markers
    final dayRegex = RegExp(r'DAY\s+(\d+):\s*(.+?)\n(.+?)(?=DAY\s+\d+:|$)', dotAll: true);
    final matches = dayRegex.allMatches(text);

    for (int i = 1; i <= numberOfDays; i++) {
      RegExpMatch? match;
      try {
        match = matches.firstWhere((m) => int.parse(m.group(1)!) == i);
      } catch (e) {
        match = null;
      }

      if (match != null) {
        final dayNumber = int.parse(match.group(1)!);
        final title = match.group(2)!.trim();
        final description = match.group(3)!.trim();

        // Extract activities
        final activities = <String>[];
        final activityLines = description.split('\n');
        for (final line in activityLines) {
          if (line.isNotEmpty && !line.contains('Estimated')) {
            activities.add(line.trim());
          }
        }

        // Extract estimated costs
        final costs = <String>[];
        final costMatch = RegExp(r'Estimated costs:(.+)', dotAll: true).firstMatch(description);
        if (costMatch != null) {
          costs.add(costMatch.group(1)!.trim());
        }

        days.add(ItineraryDay(
          dayNumber: dayNumber,
          title: title,
          description: description,
          activities: activities,
          estimatedCosts: costs,
        ));
      } else {
        // Fallback if parsing fails
        days.add(ItineraryDay(
          dayNumber: i,
          title: 'Day $i - Exploration',
          description: 'Explore local attractions and experience the destination.',
          activities: ['Breakfast at local cafe', 'Visit main attraction', 'Local lunch', 'Afternoon exploration', 'Dinner experience'],
          estimatedCosts: ['Meals: \$30-50'],
        ));
      }
    }

    return days;
  }

  /// Get mock recommendations for demo purposes
  static List<ItineraryDay> getMockItinerary(String destination, int numberOfDays) {
    final mockDays = <ItineraryDay>[];
    
    final activities = {
      'Day 1: Arrival & Orientation': [
        'Arrive at airport and check-in to hotel',
        'Rest and freshen up',
        'Explore nearby restaurants for dinner',
        'Evening stroll in hotel area'
      ],
      'Day 2: Main Attractions': [
        'Breakfast at local cafe',
        'Visit major landmark/monument',
        'Lunch at traditional restaurant',
        'Afternoon cultural site exploration',
        'Dinner with local cuisine'
      ],
      'Day 3: Adventure & Exploration': [
        'Morning: Guided tour or hiking',
        'Packed lunch in nature',
        'Afternoon: Museum or historical site',
        'Evening: Street food tour',
        'Night market exploration'
      ],
      'Day 4: Hidden Gems': [
        'Breakfast at neighborhood cafe',
        'Visit off-beat local spots',
        'Lunch at local joint',
        'Afternoon: Shopping or relaxation',
        'Evening: Sunset at scenic location'
      ],
      'Day 5: Departure Prep': [
        'Morning: Final sightseeing',
        'Lunch at favorite restaurant',
        'Shopping for souvenirs',
        'Relaxation at hotel',
        'Prepare for departure'
      ],
    };

    for (int i = 1; i <= numberOfDays && i <= 5; i++) {
      final key = activities.keys.toList()[i - 1];
      mockDays.add(ItineraryDay(
        dayNumber: i,
        title: key,
        description: 'Experience the best of $destination on day $i',
        activities: activities[key] ?? [],
        theme: ['Orientation', 'Attraction', 'Adventure', 'Local', 'Departure'][i - 1],
        estimatedCosts: ['\$${30 + (i * 10)}-\$${50 + (i * 15)} per day'],
      ));
    }

    return mockDays;
  }
}

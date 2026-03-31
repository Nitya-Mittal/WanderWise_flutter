enum TravelCompanion {
  solo('Solo', '🧑'),
  partner('Partner/Spouse', '💑'),
  family('Family', '👨‍👩‍👧‍👦'),
  friends('Friends', '👥'),
  group('Group', '👫👫');

  final String displayName;
  final String emoji;

  const TravelCompanion(this.displayName, this.emoji);

  String get description {
    switch (this) {
      case TravelCompanion.solo:
        return 'Solo adventure and exploration';
      case TravelCompanion.partner:
        return 'Romantic getaway for two';
      case TravelCompanion.family:
        return 'Family vacation with kids';
      case TravelCompanion.friends:
        return 'Friends group trip';
      case TravelCompanion.group:
        return 'Large organized group';
    }
  }
}

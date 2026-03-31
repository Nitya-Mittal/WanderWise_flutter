enum BudgetType {
  cheap('Budget', 0.8),
  moderate('Moderate', 1.0),
  luxury('Luxury', 1.5);

  final String displayName;
  final double multiplier;

  const BudgetType(this.displayName, this.multiplier);

  String get description {
    switch (this) {
      case BudgetType.cheap:
        return 'Budget-friendly options, hostels, local food';
      case BudgetType.moderate:
        return 'Balanced comfort and value, mid-range hotels';
      case BudgetType.luxury:
        return 'Premium experiences, 5-star hotels, fine dining';
    }
  }

  String get icon {
    switch (this) {
      case BudgetType.cheap:
        return '💰';
      case BudgetType.moderate:
        return '💳';
      case BudgetType.luxury:
        return '👑';
    }
  }
}

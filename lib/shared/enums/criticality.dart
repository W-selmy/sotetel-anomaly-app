enum Criticality {
  unknown,
  low,
  medium,
  high,
  critical;

  String get databaseValue => name.toUpperCase();

  String get label => switch (this) {
    Criticality.unknown => 'À déterminer',
    Criticality.low => 'Faible',
    Criticality.medium => 'Moyenne',
    Criticality.high => 'Élevée',
    Criticality.critical => 'Critique',
  };

  static Criticality fromDatabase(String value) {
    return Criticality.values.firstWhere(
      (criticality) => criticality.databaseValue == value,
    );
  }
}

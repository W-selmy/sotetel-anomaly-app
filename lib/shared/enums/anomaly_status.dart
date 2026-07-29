enum AnomalyStatus {
  newAnomaly,
  inProgress,
  resolved,
  closed,
  archived;

  String get databaseValue => switch (this) {
    AnomalyStatus.newAnomaly => 'NEW',
    AnomalyStatus.inProgress => 'IN_PROGRESS',
    AnomalyStatus.resolved => 'RESOLVED',
    AnomalyStatus.closed => 'CLOSED',
    AnomalyStatus.archived => 'ARCHIVED',
  };

  String get label => switch (this) {
    AnomalyStatus.newAnomaly => 'Nouvelle',
    AnomalyStatus.inProgress => 'En cours',
    AnomalyStatus.resolved => 'Résolue',
    AnomalyStatus.closed => 'Clôturée',
    AnomalyStatus.archived => 'Archivée',
  };

  static AnomalyStatus fromDatabase(String value) {
    return AnomalyStatus.values.firstWhere(
      (status) => status.databaseValue == value,
    );
  }
}

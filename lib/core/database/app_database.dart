import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class Users extends Table {
  TextColumn get id => text()();
  TextColumn get loginId => text().unique()();
  TextColumn get displayName => text()();
  TextColumn get passwordHash => text()();
  TextColumn get passwordSalt => text()();
  TextColumn get recoveryCodeHash => text().nullable()();
  TextColumn get role => text()();
  TextColumn get status => text()();
  DateTimeColumn get createdAtUtc => dateTime()();
  DateTimeColumn get approvedAtUtc => dateTime().nullable()();
  TextColumn get approvedByUserId => text().nullable()();
  DateTimeColumn get lastLoginAtUtc => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class AppSessions extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get userId => text()();
  DateTimeColumn get createdAtUtc => dateTime()();
  DateTimeColumn get lastActivityAtUtc => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Anomalies extends Table {
  TextColumn get id => text()();
  TextColumn get reference => text().unique()();
  TextColumn get createdByUserId => text()();
  TextColumn get siteId => text()();
  TextColumn get customSiteName => text().nullable()();
  TextColumn get equipmentType => text().nullable()();
  TextColumn get equipmentCode => text().nullable()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get category => text()();
  TextColumn get incidentType => text()();
  TextColumn get criticality => text()();
  TextColumn get status => text()();
  TextColumn get recommendation => text().nullable()();
  TextColumn get matchedRuleId => text().nullable()();
  RealColumn get matchScore => real().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  RealColumn get locationAccuracy => real().nullable()();
  DateTimeColumn get locationCapturedAtUtc => dateTime().nullable()();
  DateTimeColumn get occurredAtUtc => dateTime()();
  DateTimeColumn get createdAtUtc => dateTime()();
  DateTimeColumn get updatedAtUtc => dateTime()();
  DateTimeColumn get resolvedAtUtc => dateTime().nullable()();
  DateTimeColumn get closedAtUtc => dateTime().nullable()();
  DateTimeColumn get archivedAtUtc => dateTime().nullable()();
  TextColumn get archivedByUserId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class AnomalyPhotos extends Table {
  TextColumn get id => text()();
  TextColumn get anomalyId => text()();
  TextColumn get relativePath => text()();
  DateTimeColumn get capturedAtUtc => dateTime()();
  IntColumn get sortOrder => integer()();
  IntColumn get sizeBytes => integer()();
  TextColumn get sha256 => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class AnomalyEvents extends Table {
  TextColumn get id => text()();
  TextColumn get anomalyId => text()();
  TextColumn get actorUserId => text()();
  TextColumn get eventType => text()();
  TextColumn get oldStatus => text().nullable()();
  TextColumn get newStatus => text().nullable()();
  TextColumn get summary => text()();
  TextColumn get metadataJson => text().nullable()();
  DateTimeColumn get createdAtUtc => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Users,
    AppSessions,
    Anomalies,
    AnomalyPhotos,
    AnomalyEvents,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.defaults()
      : super(
          driftDatabase(
            name: 'smart_anomaly_manager',
          ),
        );

  @override
  int get schemaVersion => 1;
}

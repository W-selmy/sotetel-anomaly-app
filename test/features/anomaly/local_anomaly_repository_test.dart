import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_anomaly_manager/core/database/app_database.dart'
    hide Anomaly;
import 'package:smart_anomaly_manager/features/anomaly/data/repositories/local_anomaly_repository.dart';
import 'package:smart_anomaly_manager/features/anomaly/domain/entities/anomaly.dart';
import 'package:smart_anomaly_manager/features/auth/domain/entities/app_user.dart';
import 'package:smart_anomaly_manager/shared/enums/anomaly_status.dart';
import 'package:smart_anomaly_manager/shared/enums/criticality.dart';

void main() {
  late AppDatabase database;
  late LocalAnomalyRepository repository;

  final technician = AppUser(
    id: 'tech-1',
    loginId: 'tech',
    displayName: 'Technicien',
    role: UserRole.technician,
    status: UserStatus.active,
    createdAtUtc: _now,
  );
  final admin = AppUser(
    id: 'admin-1',
    loginId: 'admin',
    displayName: 'Administrateur',
    role: UserRole.admin,
    status: UserStatus.active,
    createdAtUtc: _now,
  );

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    repository = LocalAnomalyRepository(database);
    await database
        .into(database.users)
        .insert(
          UsersCompanion.insert(
            id: technician.id,
            loginId: technician.loginId,
            displayName: technician.displayName,
            passwordHash: 'test-hash',
            passwordSalt: 'test-salt',
            role: technician.role.name,
            status: technician.status.name,
            createdAtUtc: technician.createdAtUtc,
          ),
        );
  });

  tearDown(() async {
    await database.close();
  });

  test('creates an anomaly and its first history event', () async {
    await repository.create(_anomaly(), technician);

    final active = await repository.watchActive().first;
    final events = await repository.watchEvents('anomaly-1').first;

    expect(active, hasLength(1));
    expect(active.single.reference, 'ANO-20260729-TEST');
    expect(active.single.creatorLoginId, technician.loginId);
    expect(active.single.creatorDisplayName, technician.displayName);
    expect(events, hasLength(1));
    expect(events.single.eventType, 'created');
  });

  test('enforces status order and archives through an administrator', () async {
    await repository.create(_anomaly(), technician);

    await repository.changeStatus(
      anomalyId: 'anomaly-1',
      newStatus: AnomalyStatus.inProgress,
      actor: technician,
    );
    await repository.changeStatus(
      anomalyId: 'anomaly-1',
      newStatus: AnomalyStatus.resolved,
      actor: technician,
    );
    await repository.archive(anomalyId: 'anomaly-1', actor: admin);

    final active = await repository.watchActive().first;
    final archived = await repository.watchArchived().first;
    final events = await repository.watchEvents('anomaly-1').first;

    expect(active, isEmpty);
    expect(archived.single.status, AnomalyStatus.archived);
    expect(events, hasLength(5));
  });

  test('refuses archive action from a technician', () async {
    await repository.create(_anomaly(), technician);
    await repository.changeStatus(
      anomalyId: 'anomaly-1',
      newStatus: AnomalyStatus.inProgress,
      actor: technician,
    );
    await repository.changeStatus(
      anomalyId: 'anomaly-1',
      newStatus: AnomalyStatus.resolved,
      actor: technician,
    );

    await expectLater(
      repository.archive(anomalyId: 'anomaly-1', actor: technician),
      throwsA(isA<AnomalyRepositoryException>()),
    );
  });
}

final _now = DateTime.utc(2026, 7, 29);

Anomaly _anomaly() {
  return Anomaly(
    id: 'anomaly-1',
    reference: 'ANO-20260729-TEST',
    createdByUserId: 'tech-1',
    siteId: 'ARIANA_CENTRE',
    title: 'Perte de liaison',
    description: 'Équipement non joignable.',
    category: 'NETWORK',
    incidentType: 'LINK_DOWN',
    criticality: Criticality.high,
    status: AnomalyStatus.newAnomaly,
    recommendation: 'Vérifier la liaison.',
    occurredAtUtc: _now,
    createdAtUtc: _now,
    updatedAtUtc: _now,
  );
}

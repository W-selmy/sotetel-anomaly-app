import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/app_database.dart' as db;
import '../../../../shared/enums/anomaly_status.dart';
import '../../../../shared/enums/criticality.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../domain/entities/anomaly.dart';
import '../../domain/repositories/anomaly_repository.dart';
import '../../domain/services/anomaly_workflow.dart';

class AnomalyRepositoryException implements Exception {
  const AnomalyRepositoryException(this.message);

  final String message;

  @override
  String toString() => message;
}

class LocalAnomalyRepository implements AnomalyRepository {
  LocalAnomalyRepository(
    this._database, {
    Uuid? uuid,
    AnomalyWorkflow? workflow,
  }) : _uuid = uuid ?? const Uuid(),
       _workflow = workflow ?? const AnomalyWorkflow();

  final db.AppDatabase _database;
  final Uuid _uuid;
  final AnomalyWorkflow _workflow;

  @override
  Stream<List<Anomaly>> watchActive() {
    final query =
        _database.select(_database.anomalies).join([
            leftOuterJoin(
              _database.users,
              _database.users.id.equalsExp(_database.anomalies.createdByUserId),
            ),
          ])
          ..where(
            _database.anomalies.status
                .equals(AnomalyStatus.archived.databaseValue)
                .not(),
          )
          ..orderBy([OrderingTerm.desc(_database.anomalies.updatedAtUtc)]);
    return query.watch().map(
      (rows) => rows
          .map(
            (result) => _toDomain(
              result.readTable(_database.anomalies),
              creator: result.readTableOrNull(_database.users),
            ),
          )
          .toList(growable: false),
    );
  }

  @override
  Stream<List<Anomaly>> watchArchived() {
    final query =
        _database.select(_database.anomalies).join([
            leftOuterJoin(
              _database.users,
              _database.users.id.equalsExp(_database.anomalies.createdByUserId),
            ),
          ])
          ..where(
            _database.anomalies.status.equals(
              AnomalyStatus.archived.databaseValue,
            ),
          )
          ..orderBy([OrderingTerm.desc(_database.anomalies.archivedAtUtc)]);
    return query.watch().map(
      (rows) => rows
          .map(
            (result) => _toDomain(
              result.readTable(_database.anomalies),
              creator: result.readTableOrNull(_database.users),
            ),
          )
          .toList(growable: false),
    );
  }

  @override
  Stream<List<AnomalyEvent>> watchEvents(String anomalyId) {
    final query = _database.select(_database.anomalyEvents)
      ..where((table) => table.anomalyId.equals(anomalyId))
      ..orderBy([(table) => OrderingTerm.desc(table.createdAtUtc)]);
    return query.watch().map(
      (rows) => rows.map(_eventToDomain).toList(growable: false),
    );
  }

  @override
  Future<Anomaly?> getById(String id) async {
    final query = _database.select(_database.anomalies).join([
      leftOuterJoin(
        _database.users,
        _database.users.id.equalsExp(_database.anomalies.createdByUserId),
      ),
    ])..where(_database.anomalies.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) {
      return null;
    }

    final photoQuery = _database.select(_database.anomalyPhotos)
      ..where((table) => table.anomalyId.equals(id))
      ..orderBy([(table) => OrderingTerm.asc(table.sortOrder)]);
    final photos = await photoQuery.get();
    return _toDomain(
      row.readTable(_database.anomalies),
      creator: row.readTableOrNull(_database.users),
      photos: photos.map(_photoToDomain).toList(growable: false),
    );
  }

  @override
  Future<void> create(Anomaly anomaly, AppUser actor) async {
    if (anomaly.photos.length > 4) {
      throw const AnomalyRepositoryException(
        'Une anomalie ne peut contenir que quatre photos.',
      );
    }
    if (anomaly.createdByUserId != actor.id) {
      throw const AnomalyRepositoryException(
        'Le créateur de l’anomalie est invalide.',
      );
    }

    await _database.transaction(() async {
      await _database.into(_database.anomalies).insert(_toCompanion(anomaly));
      for (final photo in anomaly.photos) {
        await _database
            .into(_database.anomalyPhotos)
            .insert(
              db.AnomalyPhotosCompanion.insert(
                id: photo.id,
                anomalyId: anomaly.id,
                relativePath: photo.relativePath,
                capturedAtUtc: photo.capturedAtUtc,
                sortOrder: photo.sortOrder,
                sizeBytes: photo.sizeBytes,
                sha256: Value(photo.sha256),
              ),
            );
      }
      await _insertEvent(
        anomalyId: anomaly.id,
        actorUserId: actor.id,
        eventType: 'created',
        newStatus: AnomalyStatus.newAnomaly,
        summary: 'Anomalie créée.',
        createdAtUtc: anomaly.createdAtUtc,
      );
    });
  }

  @override
  Future<void> update(Anomaly anomaly, AppUser actor) async {
    final existing = await _getRow(anomaly.id);
    final existingStatus = AnomalyStatus.fromDatabase(existing.status);
    if (existingStatus == AnomalyStatus.closed ||
        existingStatus == AnomalyStatus.archived) {
      throw const AnomalyRepositoryException(
        'Une anomalie clôturée ou archivée ne peut pas être modifiée.',
      );
    }
    _requireOwnerOrAdmin(existing.createdByUserId, actor);

    await _database.transaction(() async {
      await (_database.update(
        _database.anomalies,
      )..where((table) => table.id.equals(anomaly.id))).write(
        db.AnomaliesCompanion(
          siteId: Value(anomaly.siteId),
          customSiteName: Value(anomaly.customSiteName),
          equipmentType: Value(anomaly.equipmentType),
          equipmentCode: Value(anomaly.equipmentCode),
          title: Value(anomaly.title),
          description: Value(anomaly.description),
          category: Value(anomaly.category),
          incidentType: Value(anomaly.incidentType),
          criticality: Value(anomaly.criticality.databaseValue),
          recommendation: Value(anomaly.recommendation),
          matchedRuleId: Value(anomaly.matchedRuleId),
          matchScore: Value(anomaly.matchScore),
          latitude: Value(anomaly.latitude),
          longitude: Value(anomaly.longitude),
          locationAccuracy: Value(anomaly.locationAccuracy),
          locationCapturedAtUtc: Value(anomaly.locationCapturedAtUtc),
          updatedAtUtc: Value(DateTime.now().toUtc()),
        ),
      );
      await _insertEvent(
        anomalyId: anomaly.id,
        actorUserId: actor.id,
        eventType: 'edited',
        summary: 'Informations de l’anomalie modifiées.',
      );
    });
  }

  @override
  Future<void> changeStatus({
    required String anomalyId,
    required AnomalyStatus newStatus,
    required AppUser actor,
  }) async {
    final existing = await _getRow(anomalyId);
    _requireOwnerOrAdmin(existing.createdByUserId, actor);
    final oldStatus = AnomalyStatus.fromDatabase(existing.status);
    if (!_workflow.canTransition(oldStatus, newStatus)) {
      throw AnomalyRepositoryException(
        'Transition ${oldStatus.label} vers ${newStatus.label} interdite.',
      );
    }

    final now = DateTime.now().toUtc();
    await _database.transaction(() async {
      await (_database.update(
        _database.anomalies,
      )..where((table) => table.id.equals(anomalyId))).write(
        db.AnomaliesCompanion(
          status: Value(newStatus.databaseValue),
          updatedAtUtc: Value(now),
          resolvedAtUtc: Value(
            newStatus == AnomalyStatus.resolved ? now : existing.resolvedAtUtc,
          ),
          closedAtUtc: Value(
            newStatus == AnomalyStatus.closed ? now : existing.closedAtUtc,
          ),
        ),
      );
      await _insertEvent(
        anomalyId: anomalyId,
        actorUserId: actor.id,
        eventType: 'statusChanged',
        oldStatus: oldStatus,
        newStatus: newStatus,
        summary: 'Statut changé vers ${newStatus.label}.',
        createdAtUtc: now,
      );
    });
  }

  @override
  Future<void> archive({
    required String anomalyId,
    required AppUser actor,
  }) async {
    if (actor.role != UserRole.admin) {
      throw const AnomalyRepositoryException(
        'Seul un administrateur peut archiver une anomalie.',
      );
    }

    final existing = await _getRow(anomalyId);
    final oldStatus = AnomalyStatus.fromDatabase(existing.status);
    if (oldStatus != AnomalyStatus.resolved &&
        oldStatus != AnomalyStatus.closed) {
      throw const AnomalyRepositoryException(
        'Seule une anomalie résolue ou clôturée peut être archivée.',
      );
    }

    final now = DateTime.now().toUtc();
    await _database.transaction(() async {
      if (oldStatus == AnomalyStatus.resolved) {
        await _insertEvent(
          anomalyId: anomalyId,
          actorUserId: actor.id,
          eventType: 'statusChanged',
          oldStatus: oldStatus,
          newStatus: AnomalyStatus.closed,
          summary: 'Anomalie clôturée avant archivage.',
          createdAtUtc: now,
        );
      }

      await (_database.update(
        _database.anomalies,
      )..where((table) => table.id.equals(anomalyId))).write(
        db.AnomaliesCompanion(
          status: Value(AnomalyStatus.archived.databaseValue),
          updatedAtUtc: Value(now),
          closedAtUtc: Value(existing.closedAtUtc ?? now),
          archivedAtUtc: Value(now),
          archivedByUserId: Value(actor.id),
        ),
      );
      await _insertEvent(
        anomalyId: anomalyId,
        actorUserId: actor.id,
        eventType: 'archived',
        oldStatus: oldStatus == AnomalyStatus.resolved
            ? AnomalyStatus.closed
            : oldStatus,
        newStatus: AnomalyStatus.archived,
        summary: 'Anomalie archivée.',
        createdAtUtc: now,
      );
    });
  }

  Future<db.Anomaly> _getRow(String id) async {
    final query = _database.select(_database.anomalies)
      ..where((table) => table.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) {
      throw const AnomalyRepositoryException('Anomalie introuvable.');
    }
    return row;
  }

  void _requireOwnerOrAdmin(String ownerId, AppUser actor) {
    if (actor.id != ownerId && !actor.isAdmin) {
      throw const AnomalyRepositoryException(
        'Vous n’êtes pas autorisé à modifier cette anomalie.',
      );
    }
  }

  Future<void> _insertEvent({
    required String anomalyId,
    required String actorUserId,
    required String eventType,
    required String summary,
    AnomalyStatus? oldStatus,
    AnomalyStatus? newStatus,
    DateTime? createdAtUtc,
  }) {
    return _database
        .into(_database.anomalyEvents)
        .insert(
          db.AnomalyEventsCompanion.insert(
            id: _uuid.v4(),
            anomalyId: anomalyId,
            actorUserId: actorUserId,
            eventType: eventType,
            oldStatus: Value(oldStatus?.databaseValue),
            newStatus: Value(newStatus?.databaseValue),
            summary: summary,
            createdAtUtc: createdAtUtc ?? DateTime.now().toUtc(),
          ),
        );
  }

  db.AnomaliesCompanion _toCompanion(Anomaly anomaly) {
    return db.AnomaliesCompanion.insert(
      id: anomaly.id,
      reference: anomaly.reference,
      createdByUserId: anomaly.createdByUserId,
      siteId: anomaly.siteId,
      customSiteName: Value(anomaly.customSiteName),
      equipmentType: Value(anomaly.equipmentType),
      equipmentCode: Value(anomaly.equipmentCode),
      title: anomaly.title,
      description: anomaly.description,
      category: anomaly.category,
      incidentType: anomaly.incidentType,
      criticality: anomaly.criticality.databaseValue,
      status: anomaly.status.databaseValue,
      recommendation: Value(anomaly.recommendation),
      matchedRuleId: Value(anomaly.matchedRuleId),
      matchScore: Value(anomaly.matchScore),
      latitude: Value(anomaly.latitude),
      longitude: Value(anomaly.longitude),
      locationAccuracy: Value(anomaly.locationAccuracy),
      locationCapturedAtUtc: Value(anomaly.locationCapturedAtUtc),
      occurredAtUtc: anomaly.occurredAtUtc,
      createdAtUtc: anomaly.createdAtUtc,
      updatedAtUtc: anomaly.updatedAtUtc,
      resolvedAtUtc: Value(anomaly.resolvedAtUtc),
      closedAtUtc: Value(anomaly.closedAtUtc),
      archivedAtUtc: Value(anomaly.archivedAtUtc),
      archivedByUserId: Value(anomaly.archivedByUserId),
    );
  }

  Anomaly _toDomain(
    db.Anomaly row, {
    db.User? creator,
    List<AnomalyPhoto> photos = const [],
  }) {
    return Anomaly(
      id: row.id,
      reference: row.reference,
      createdByUserId: row.createdByUserId,
      creatorLoginId: creator?.loginId,
      creatorDisplayName: creator?.displayName,
      siteId: row.siteId,
      customSiteName: row.customSiteName,
      equipmentType: row.equipmentType,
      equipmentCode: row.equipmentCode,
      title: row.title,
      description: row.description,
      category: row.category,
      incidentType: row.incidentType,
      criticality: Criticality.fromDatabase(row.criticality),
      status: AnomalyStatus.fromDatabase(row.status),
      recommendation: row.recommendation,
      matchedRuleId: row.matchedRuleId,
      matchScore: row.matchScore,
      latitude: row.latitude,
      longitude: row.longitude,
      locationAccuracy: row.locationAccuracy,
      locationCapturedAtUtc: row.locationCapturedAtUtc?.toUtc(),
      occurredAtUtc: row.occurredAtUtc.toUtc(),
      createdAtUtc: row.createdAtUtc.toUtc(),
      updatedAtUtc: row.updatedAtUtc.toUtc(),
      resolvedAtUtc: row.resolvedAtUtc?.toUtc(),
      closedAtUtc: row.closedAtUtc?.toUtc(),
      archivedAtUtc: row.archivedAtUtc?.toUtc(),
      archivedByUserId: row.archivedByUserId,
      photos: photos,
    );
  }

  AnomalyPhoto _photoToDomain(db.AnomalyPhoto row) {
    return AnomalyPhoto(
      id: row.id,
      anomalyId: row.anomalyId,
      relativePath: row.relativePath,
      capturedAtUtc: row.capturedAtUtc.toUtc(),
      sortOrder: row.sortOrder,
      sizeBytes: row.sizeBytes,
      sha256: row.sha256,
    );
  }

  AnomalyEvent _eventToDomain(db.AnomalyEvent row) {
    return AnomalyEvent(
      id: row.id,
      anomalyId: row.anomalyId,
      actorUserId: row.actorUserId,
      eventType: row.eventType,
      oldStatus: row.oldStatus == null
          ? null
          : AnomalyStatus.fromDatabase(row.oldStatus!),
      newStatus: row.newStatus == null
          ? null
          : AnomalyStatus.fromDatabase(row.newStatus!),
      summary: row.summary,
      metadataJson: row.metadataJson,
      createdAtUtc: row.createdAtUtc.toUtc(),
    );
  }
}

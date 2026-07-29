import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/database_provider.dart';
import '../../../../core/services/photo_storage_service.dart';
import '../../../../shared/enums/anomaly_status.dart';
import '../../../../shared/enums/criticality.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/repositories/local_anomaly_repository.dart';
import '../../domain/entities/anomaly.dart';
import '../../domain/repositories/anomaly_repository.dart';

final anomalyRepositoryProvider = Provider<AnomalyRepository>((ref) {
  return LocalAnomalyRepository(ref.watch(appDatabaseProvider));
});

final photoStorageProvider = Provider<PhotoStorageService>((ref) {
  return PhotoStorageService();
});

final activeAnomaliesProvider = StreamProvider<List<Anomaly>>((ref) {
  return ref.watch(anomalyRepositoryProvider).watchActive();
});

final archivedAnomaliesProvider = StreamProvider<List<Anomaly>>((ref) {
  return ref.watch(anomalyRepositoryProvider).watchArchived();
});

final anomalyDetailsProvider = FutureProvider.autoDispose
    .family<Anomaly?, String>((ref, id) {
      return ref.watch(anomalyRepositoryProvider).getById(id);
    });

final anomalyEventsProvider = StreamProvider.autoDispose
    .family<List<AnomalyEvent>, String>((ref, id) {
      return ref.watch(anomalyRepositoryProvider).watchEvents(id);
    });

class CreateAnomalyInput {
  const CreateAnomalyInput({
    required this.siteId,
    required this.title,
    required this.description,
    required this.category,
    required this.incidentType,
    required this.criticality,
    required this.recommendation,
    this.customSiteName,
    this.equipmentType,
    this.equipmentCode,
    this.matchedRuleId,
    this.matchScore,
    this.latitude,
    this.longitude,
    this.locationAccuracy,
    this.locationCapturedAtUtc,
    this.pendingPhotoPaths = const [],
  });

  final String siteId;
  final String? customSiteName;
  final String? equipmentType;
  final String? equipmentCode;
  final String title;
  final String description;
  final String category;
  final String incidentType;
  final Criticality criticality;
  final String recommendation;
  final String? matchedRuleId;
  final double? matchScore;
  final double? latitude;
  final double? longitude;
  final double? locationAccuracy;
  final DateTime? locationCapturedAtUtc;
  final List<String> pendingPhotoPaths;
}

class AnomalyActions {
  AnomalyActions(this.ref, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final Ref ref;
  final Uuid _uuid;

  AppUser get _currentUser {
    final user = ref.read(authControllerProvider).valueOrNull?.currentUser;
    if (user == null) {
      throw const AnomalyRepositoryException('Aucune session active.');
    }
    return user;
  }

  Future<Anomaly> create(CreateAnomalyInput input) async {
    final now = DateTime.now().toUtc();
    final id = _uuid.v4();
    final compactId = id.replaceAll('-', '').substring(0, 4).toUpperCase();
    final date =
        '${now.year.toString().padLeft(4, '0')}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}';
    final actor = _currentUser;
    final photoStorage = ref.read(photoStorageProvider);
    final photos = await photoStorage.storePhotos(
      anomalyId: id,
      sourcePaths: input.pendingPhotoPaths,
    );
    final anomaly = Anomaly(
      id: id,
      reference: 'ANO-$date-$compactId',
      createdByUserId: actor.id,
      siteId: input.siteId,
      customSiteName: input.customSiteName,
      equipmentType: input.equipmentType,
      equipmentCode: input.equipmentCode,
      title: input.title.trim(),
      description: input.description.trim(),
      category: input.category,
      incidentType: input.incidentType,
      criticality: input.criticality,
      status: AnomalyStatus.newAnomaly,
      recommendation: input.recommendation,
      matchedRuleId: input.matchedRuleId,
      matchScore: input.matchScore,
      latitude: input.latitude,
      longitude: input.longitude,
      locationAccuracy: input.locationAccuracy,
      locationCapturedAtUtc: input.locationCapturedAtUtc,
      occurredAtUtc: now,
      createdAtUtc: now,
      updatedAtUtc: now,
      photos: photos,
    );
    try {
      await ref.read(anomalyRepositoryProvider).create(anomaly, actor);
    } on Object {
      await photoStorage.deleteAnomalyPhotos(id);
      rethrow;
    }
    return anomaly;
  }

  Future<void> changeStatus(String anomalyId, AnomalyStatus newStatus) async {
    await ref
        .read(anomalyRepositoryProvider)
        .changeStatus(
          anomalyId: anomalyId,
          newStatus: newStatus,
          actor: _currentUser,
        );
    ref.invalidate(anomalyDetailsProvider(anomalyId));
  }

  Future<void> update(Anomaly anomaly) async {
    await ref
        .read(anomalyRepositoryProvider)
        .update(
          anomaly.copyWith(updatedAtUtc: DateTime.now().toUtc()),
          _currentUser,
        );
    ref.invalidate(anomalyDetailsProvider(anomaly.id));
  }

  Future<void> archive(String anomalyId) async {
    await ref
        .read(anomalyRepositoryProvider)
        .archive(anomalyId: anomalyId, actor: _currentUser);
    ref.invalidate(anomalyDetailsProvider(anomalyId));
  }
}

final anomalyActionsProvider = Provider<AnomalyActions>(AnomalyActions.new);

import '../../../../shared/enums/anomaly_status.dart';
import '../../../../shared/enums/criticality.dart';

class Anomaly {
  const Anomaly({
    required this.id,
    required this.reference,
    required this.createdByUserId,
    required this.siteId,
    required this.title,
    required this.description,
    required this.category,
    required this.incidentType,
    required this.criticality,
    required this.status,
    required this.occurredAtUtc,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.creatorLoginId,
    this.creatorDisplayName,
    this.customSiteName,
    this.equipmentType,
    this.equipmentCode,
    this.recommendation,
    this.matchedRuleId,
    this.matchScore,
    this.latitude,
    this.longitude,
    this.locationAccuracy,
    this.locationCapturedAtUtc,
    this.resolvedAtUtc,
    this.closedAtUtc,
    this.archivedAtUtc,
    this.archivedByUserId,
    this.photos = const [],
  });

  final String id;
  final String reference;
  final String createdByUserId;
  final String? creatorLoginId;
  final String? creatorDisplayName;
  final String siteId;
  final String? customSiteName;
  final String? equipmentType;
  final String? equipmentCode;
  final String title;
  final String description;
  final String category;
  final String incidentType;
  final Criticality criticality;
  final AnomalyStatus status;
  final String? recommendation;
  final String? matchedRuleId;
  final double? matchScore;
  final double? latitude;
  final double? longitude;
  final double? locationAccuracy;
  final DateTime? locationCapturedAtUtc;
  final DateTime occurredAtUtc;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;
  final DateTime? resolvedAtUtc;
  final DateTime? closedAtUtc;
  final DateTime? archivedAtUtc;
  final String? archivedByUserId;
  final List<AnomalyPhoto> photos;

  String get displaySite {
    if (siteId == 'OTHER') {
      return customSiteName ?? 'Autre site';
    }
    return switch (siteId) {
      'ARIANA_CENTRE' => 'Site Ariana Centre',
      'TUNIS_NORD' => 'Site Tunis Nord',
      'BEN_AROUS' => 'Site Ben Arous',
      'BIZERTE' => 'Site Bizerte',
      'SOUSSE' => 'Site Sousse',
      'SFAX_NORD' => 'Site Sfax Nord',
      'KAIROUAN' => 'Site Kairouan',
      'NABEUL' => 'Site Nabeul',
      'GABES' => 'Site Gabès',
      'MEDENINE' => 'Site Médenine',
      _ => siteId,
    };
  }

  bool get isEditable =>
      status != AnomalyStatus.closed && status != AnomalyStatus.archived;

  Anomaly copyWith({
    String? siteId,
    String? customSiteName,
    String? equipmentType,
    String? equipmentCode,
    String? title,
    String? description,
    String? category,
    String? incidentType,
    Criticality? criticality,
    String? recommendation,
    String? matchedRuleId,
    double? matchScore,
    double? latitude,
    double? longitude,
    double? locationAccuracy,
    DateTime? locationCapturedAtUtc,
    DateTime? updatedAtUtc,
    List<AnomalyPhoto>? photos,
  }) {
    return Anomaly(
      id: id,
      reference: reference,
      createdByUserId: createdByUserId,
      creatorLoginId: creatorLoginId,
      creatorDisplayName: creatorDisplayName,
      siteId: siteId ?? this.siteId,
      customSiteName: customSiteName ?? this.customSiteName,
      equipmentType: equipmentType ?? this.equipmentType,
      equipmentCode: equipmentCode ?? this.equipmentCode,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      incidentType: incidentType ?? this.incidentType,
      criticality: criticality ?? this.criticality,
      status: status,
      recommendation: recommendation ?? this.recommendation,
      matchedRuleId: matchedRuleId ?? this.matchedRuleId,
      matchScore: matchScore ?? this.matchScore,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationAccuracy: locationAccuracy ?? this.locationAccuracy,
      locationCapturedAtUtc:
          locationCapturedAtUtc ?? this.locationCapturedAtUtc,
      occurredAtUtc: occurredAtUtc,
      createdAtUtc: createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      resolvedAtUtc: resolvedAtUtc,
      closedAtUtc: closedAtUtc,
      archivedAtUtc: archivedAtUtc,
      archivedByUserId: archivedByUserId,
      photos: photos ?? this.photos,
    );
  }
}

class AnomalyPhoto {
  const AnomalyPhoto({
    required this.id,
    required this.anomalyId,
    required this.relativePath,
    required this.capturedAtUtc,
    required this.sortOrder,
    required this.sizeBytes,
    this.sha256,
  });

  final String id;
  final String anomalyId;
  final String relativePath;
  final DateTime capturedAtUtc;
  final int sortOrder;
  final int sizeBytes;
  final String? sha256;
}

class AnomalyEvent {
  const AnomalyEvent({
    required this.id,
    required this.anomalyId,
    required this.actorUserId,
    required this.eventType,
    required this.summary,
    required this.createdAtUtc,
    this.oldStatus,
    this.newStatus,
    this.metadataJson,
  });

  final String id;
  final String anomalyId;
  final String actorUserId;
  final String eventType;
  final AnomalyStatus? oldStatus;
  final AnomalyStatus? newStatus;
  final String summary;
  final String? metadataJson;
  final DateTime createdAtUtc;
}

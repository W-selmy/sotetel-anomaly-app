class Anomaly {
  final String id;
  final String reference;
  final String title;
  final String description;
  final String site;
  final String category;
  final String criticality;
  final String status;
  final String equipmentCode;
  final String equipmentType;
  final double latitude;
  final double longitude;
  final double accuracy;
  final List<String> photos;
  final String technician;
  final bool exported;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Anomaly({
    required this.id,
    required this.reference,
    required this.title,
    required this.description,
    required this.site,
    required this.category,
    required this.criticality,
    required this.status,
    required this.equipmentCode,
    required this.equipmentType,
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.photos,
    required this.technician,
    required this.exported,
    required this.createdAt,
    required this.updatedAt,
  });
}

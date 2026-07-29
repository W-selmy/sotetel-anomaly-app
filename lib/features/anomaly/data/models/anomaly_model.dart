import 'package:isar/isar.dart';

part 'anomaly_model.g.dart';

@collection
class AnomalyModel {
  Id isarId = Isar.autoIncrement;

  late String id;
  late String reference;

  late String equipmentCode;
  late String equipmentType;

  late String title;
  late String description;

  late String category;
  late String criticality;
  late String status;

  late String site;

  late double latitude;
  late double longitude;
  late double accuracy;

  late List<String> photos;

  late String technician;

  late bool exported;

  late DateTime createdAt;
  late DateTime updatedAt;
}
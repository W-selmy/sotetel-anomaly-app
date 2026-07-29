import 'package:isar/isar.dart';

import '../../../../core/database/app_database.dart';
import '../models/anomaly_model.dart';

class AnomalyRepositoryImpl {
  final db = AppDatabase.isar;

  Future<void> create(AnomalyModel anomaly) async {
    await db.writeTxn(() async {
      await db.anomalyModels.put(anomaly);
    });
  }

  Future<List<AnomalyModel>> getAll() {
    return db.anomalyModels.where().findAll();
  }

  Future<void> delete(Id id) async {
    await db.writeTxn(() async {
      await db.anomalyModels.delete(id);
    });
  }
}
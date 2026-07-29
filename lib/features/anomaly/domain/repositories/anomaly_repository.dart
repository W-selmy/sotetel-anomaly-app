import '../entities/anomaly.dart';

abstract class AnomalyRepository {
  Future<List<Anomaly>> getAll();
  Future<Anomaly?> getById(String id);
  Future<void> create(Anomaly anomaly);
  Future<void> update(Anomaly anomaly);
  Future<void> delete(String id);
}

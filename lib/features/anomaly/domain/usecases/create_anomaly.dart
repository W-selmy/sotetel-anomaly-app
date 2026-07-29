import '../entities/anomaly.dart';
import '../repositories/anomaly_repository.dart';

class CreateAnomaly {
  final AnomalyRepository repository;

  CreateAnomaly(this.repository);

  Future<void> call(Anomaly anomaly) {
    return repository.create(anomaly);
  }
}

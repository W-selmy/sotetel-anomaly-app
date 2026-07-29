import '../../../auth/domain/entities/app_user.dart';
import '../entities/anomaly.dart';
import '../../../../shared/enums/anomaly_status.dart';

abstract class AnomalyRepository {
  Stream<List<Anomaly>> watchActive();

  Stream<List<Anomaly>> watchArchived();

  Stream<List<AnomalyEvent>> watchEvents(String anomalyId);

  Future<Anomaly?> getById(String id);

  Future<void> create(Anomaly anomaly, AppUser actor);

  Future<void> update(Anomaly anomaly, AppUser actor);

  Future<void> changeStatus({
    required String anomalyId,
    required AnomalyStatus newStatus,
    required AppUser actor,
  });

  Future<void> archive({required String anomalyId, required AppUser actor});
}

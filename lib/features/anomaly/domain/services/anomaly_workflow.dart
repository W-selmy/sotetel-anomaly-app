import '../../../../shared/enums/anomaly_status.dart';

class AnomalyWorkflow {
  const AnomalyWorkflow();

  bool canTransition(AnomalyStatus from, AnomalyStatus to) {
    return switch (from) {
      AnomalyStatus.newAnomaly => to == AnomalyStatus.inProgress,
      AnomalyStatus.inProgress => to == AnomalyStatus.resolved,
      AnomalyStatus.resolved => to == AnomalyStatus.closed,
      AnomalyStatus.closed || AnomalyStatus.archived => false,
    };
  }

  AnomalyStatus? nextStatus(AnomalyStatus current) {
    return switch (current) {
      AnomalyStatus.newAnomaly => AnomalyStatus.inProgress,
      AnomalyStatus.inProgress => AnomalyStatus.resolved,
      AnomalyStatus.resolved => AnomalyStatus.closed,
      AnomalyStatus.closed || AnomalyStatus.archived => null,
    };
  }
}

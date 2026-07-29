import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_anomaly_repository.dart';
import '../../domain/entities/anomaly.dart';

final anomalyRepositoryProvider =
    Provider((ref) => MockAnomalyRepository());

final anomalyListProvider =
    FutureProvider<List<Anomaly>>((ref) async {
  return ref.read(anomalyRepositoryProvider).getAll();
});
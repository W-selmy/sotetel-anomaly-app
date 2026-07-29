import '../../domain/entities/anomaly.dart';
import '../../domain/repositories/anomaly_repository.dart';

class MockAnomalyRepository implements AnomalyRepository {
  final List<Anomaly> _items = [
    Anomaly(
      id: "1",
      reference: "ANO-2026-001",
      title: "Panne électrique",
      description: "Disjoncteur défectueux",
      site: "Site Ariana Centre",
      category: "Électrique",
      criticality: "Critique",
      status: "Nouvelle",
      equipmentCode: "EQ-001",
      equipmentType: "Armoire électrique",
      latitude: 36.866,
      longitude: 10.164,
      accuracy: 5,
      photos: [],
      technician: "Wael Selmi",
      exported: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];

  @override
  Future<void> create(Anomaly anomaly) async => _items.add(anomaly);

  @override
  Future<void> delete(String id) async =>
      _items.removeWhere((e) => e.id == id);

  @override
  Future<List<Anomaly>> getAll() async => _items;

  @override
  Future<Anomaly?> getById(String id) async =>
      _items.where((e) => e.id == id).firstOrNull;

  @override
  Future<void> update(Anomaly anomaly) async {
    final index = _items.indexWhere((e) => e.id == anomaly.id);
    if (index != -1) _items[index] = anomaly;
  }
}
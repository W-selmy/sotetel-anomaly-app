import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/asset_rule_repository.dart';
import '../../data/repositories/asset_reference_repository.dart';
import '../../domain/entities/reference_catalog.dart';
import '../../domain/entities/rule_definition.dart';
import '../../domain/repositories/rule_repository.dart';
import '../../domain/services/rule_engine.dart';

final ruleRepositoryProvider = Provider<RuleRepository>((ref) {
  return AssetRuleRepository();
});

final ruleCatalogProvider = FutureProvider<RuleCatalog>((ref) {
  return ref.watch(ruleRepositoryProvider).loadCatalog();
});

final ruleEngineProvider = Provider<AsyncValue<RuleEngine>>((ref) {
  return ref.watch(ruleCatalogProvider).whenData(RuleEngine.new);
});

final referenceCatalogProvider = FutureProvider<ReferenceCatalog>((ref) {
  return AssetReferenceRepository().load();
});

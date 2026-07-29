import '../entities/rule_definition.dart';

abstract class RuleRepository {
  Future<RuleCatalog> loadCatalog();
}

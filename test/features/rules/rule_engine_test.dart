import 'package:flutter_test/flutter_test.dart';
import 'package:smart_anomaly_manager/features/rules/domain/entities/rule_definition.dart';
import 'package:smart_anomaly_manager/features/rules/domain/entities/rule_match_result.dart';
import 'package:smart_anomaly_manager/features/rules/domain/services/rule_engine.dart';

void main() {
  const catalog = RuleCatalog(
    schemaVersion: 1,
    rulesVersion: 'test',
    rules: [
      RuleDefinition(
        id: 'NETWORK_1',
        title: 'Perte de liaison',
        category: 'NETWORK',
        incidentType: 'LINK_DOWN',
        keywords: ['réseau', 'équipement non joignable'],
        excludedKeywords: [],
        criticality: 'HIGH',
        recommendation: 'Vérifier la liaison.',
        priority: 90,
        enabled: true,
      ),
      RuleDefinition(
        id: 'ELECTRICAL_1',
        title: 'Court-circuit',
        category: 'ELECTRICAL',
        incidentType: 'SHORT_CIRCUIT',
        keywords: ['court-circuit', 'étincelle'],
        excludedKeywords: [],
        criticality: 'CRITICAL',
        recommendation: 'Sécuriser la zone.',
        priority: 100,
        enabled: true,
      ),
    ],
  );

  const engine = RuleEngine(catalog);

  test('matches selected incident type and category', () {
    final result = engine.match(
      category: 'NETWORK',
      incidentType: 'LINK_DOWN',
      description: 'Équipement non joignable sur le réseau.',
    );

    expect(result.matched, isTrue);
    expect(result.ruleId, 'NETWORK_1');
    expect(result.criticality, 'HIGH');
    expect(result.score, greaterThanOrEqualTo(60));
  });

  test('normalizes accents and case', () {
    expect(
      RuleEngine.normalize('ÉQUIPEMENT  non-joignable'),
      'equipement non joignable',
    );
  });

  test('returns the required fallback when no rule matches', () {
    final result = engine.match(
      category: 'OTHER',
      incidentType: '',
      description: 'Cas inconnu',
    );

    expect(result.matched, isFalse);
    expect(result.recommendation, RuleMatchResult.fallbackMessage);
  });
}

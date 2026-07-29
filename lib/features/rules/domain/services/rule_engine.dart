import '../entities/rule_definition.dart';
import '../entities/rule_match_result.dart';

class RuleEngine {
  const RuleEngine(this._catalog, {this.minimumScore = 60});

  final RuleCatalog _catalog;
  final int minimumScore;

  RuleMatchResult match({
    required String category,
    required String incidentType,
    required String description,
  }) {
    final normalizedDescription = normalize(description);
    final normalizedCategory = category.trim().toUpperCase();
    final normalizedIncidentType = incidentType.trim().toUpperCase();

    RuleDefinition? bestRule;
    var bestScore = -1;

    for (final rule in _catalog.rules.where((item) => item.enabled)) {
      var score = 0;

      if (rule.category.toUpperCase() == normalizedCategory) {
        score += 30;
      }
      if (normalizedIncidentType.isNotEmpty &&
          rule.incidentType.toUpperCase() == normalizedIncidentType) {
        score += 50;
      }

      for (final excluded in rule.excludedKeywords) {
        if (normalizedDescription.contains(normalize(excluded))) {
          score -= 100;
        }
      }

      for (final keyword in rule.keywords) {
        final normalizedKeyword = normalize(keyword);
        if (normalizedKeyword.isNotEmpty &&
            normalizedDescription.contains(normalizedKeyword)) {
          score += normalizedKeyword.contains(' ') ? 10 : 4;
        }
      }

      final isBetter =
          score > bestScore ||
          (score == bestScore &&
              bestRule != null &&
              rule.priority > bestRule.priority);
      if (isBetter) {
        bestScore = score;
        bestRule = rule;
      }
    }

    if (bestRule == null || bestScore < minimumScore) {
      return RuleMatchResult.noMatch();
    }

    return RuleMatchResult(
      matched: true,
      ruleId: bestRule.id,
      score: bestScore.toDouble(),
      criticality: bestRule.criticality,
      recommendation:
          bestRule.recommendation ?? RuleMatchResult.fallbackMessage,
    );
  }

  static String normalize(String value) {
    const replacements = {
      'à': 'a',
      'â': 'a',
      'ä': 'a',
      'á': 'a',
      'ç': 'c',
      'é': 'e',
      'è': 'e',
      'ê': 'e',
      'ë': 'e',
      'î': 'i',
      'ï': 'i',
      'ô': 'o',
      'ö': 'o',
      'ù': 'u',
      'û': 'u',
      'ü': 'u',
      'ÿ': 'y',
      'œ': 'oe',
    };

    final buffer = StringBuffer();
    for (final rune in value.toLowerCase().runes) {
      final character = String.fromCharCode(rune);
      buffer.write(replacements[character] ?? character);
    }

    return buffer
        .toString()
        .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
        .trim()
        .replaceAll(RegExp(r'\s+'), ' ');
  }
}

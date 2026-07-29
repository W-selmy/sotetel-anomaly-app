class RuleMatchResult {
  const RuleMatchResult({
    required this.matched,
    required this.score,
    required this.recommendation,
    this.ruleId,
    this.criticality,
  });

  static const fallbackMessage =
      'Aucune recommandation prédéfinie trouvée. '
      'Effectuer un diagnostic manuel.';

  final bool matched;
  final String? ruleId;
  final double score;
  final String? criticality;
  final String recommendation;

  factory RuleMatchResult.noMatch() {
    return const RuleMatchResult(
      matched: false,
      score: 0,
      recommendation: fallbackMessage,
    );
  }
}

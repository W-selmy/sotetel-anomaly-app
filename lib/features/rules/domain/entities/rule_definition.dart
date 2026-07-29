class RuleDefinition {
  const RuleDefinition({
    required this.id,
    required this.title,
    required this.category,
    required this.incidentType,
    required this.keywords,
    required this.excludedKeywords,
    required this.criticality,
    required this.recommendation,
    required this.priority,
    required this.enabled,
  });

  final String id;
  final String title;
  final String category;
  final String incidentType;
  final List<String> keywords;
  final List<String> excludedKeywords;
  final String criticality;
  final String? recommendation;
  final int priority;
  final bool enabled;

  factory RuleDefinition.fromJson(Map<String, Object?> json) {
    return RuleDefinition(
      id: json['id']! as String,
      title: json['title']! as String,
      category: json['category']! as String,
      incidentType: json['incidentType']! as String,
      keywords: List<String>.from(json['keywords']! as List),
      excludedKeywords: List<String>.from(json['excludedKeywords']! as List),
      criticality: json['criticality']! as String,
      recommendation: json['recommendation'] as String?,
      priority: json['priority']! as int,
      enabled: json['enabled']! as bool,
    );
  }
}

class RuleCatalog {
  const RuleCatalog({
    required this.schemaVersion,
    required this.rulesVersion,
    required this.rules,
  });

  final int schemaVersion;
  final String rulesVersion;
  final List<RuleDefinition> rules;
}

class ReferenceOption {
  const ReferenceOption({required this.id, required this.label});

  final String id;
  final String label;

  factory ReferenceOption.fromJson(Map<String, Object?> json) {
    return ReferenceOption(
      id: json['id']! as String,
      label: json['label']! as String,
    );
  }
}

class ReferenceCatalog {
  const ReferenceCatalog({
    required this.categories,
    required this.sites,
    required this.equipmentTypes,
  });

  final List<ReferenceOption> categories;
  final List<ReferenceOption> sites;
  final List<ReferenceOption> equipmentTypes;
}

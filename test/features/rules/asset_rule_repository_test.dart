import 'package:flutter_test/flutter_test.dart';
import 'package:smart_anomaly_manager/features/rules/data/repositories/asset_rule_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads and validates the bundled incident catalog', () async {
    final catalog = await AssetRuleRepository().loadCatalog();

    expect(catalog.schemaVersion, 1);
    expect(catalog.rulesVersion, isNotEmpty);
    expect(catalog.rules.length, greaterThanOrEqualTo(20));
    expect(
      catalog.rules.every((rule) => rule.recommendation?.isNotEmpty ?? false),
      isTrue,
    );
  });
}

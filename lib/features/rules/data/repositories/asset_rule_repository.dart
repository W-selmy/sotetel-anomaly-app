import 'dart:convert';

import 'package:flutter/services.dart';

import '../../domain/entities/rule_definition.dart';
import '../../domain/repositories/rule_repository.dart';

class RuleConfigurationException implements Exception {
  const RuleConfigurationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class AssetRuleRepository implements RuleRepository {
  AssetRuleRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  @override
  Future<RuleCatalog> loadCatalog() async {
    try {
      final source = await _bundle.loadString('assets/config/rules.json');
      final json = jsonDecode(source) as Map<String, Object?>;
      final schemaVersion = json['schemaVersion']! as int;
      if (schemaVersion != 1) {
        throw RuleConfigurationException(
          'Version de schéma non supportée : $schemaVersion.',
        );
      }

      final rules = (json['rules']! as List)
          .map((item) => RuleDefinition.fromJson(item! as Map<String, Object?>))
          .toList(growable: false);

      if (rules.isEmpty) {
        throw const RuleConfigurationException(
          'Le catalogue de règles est vide.',
        );
      }
      final ids = rules.map((rule) => rule.id).toSet();
      if (ids.length != rules.length) {
        throw const RuleConfigurationException(
          'Le catalogue contient des identifiants en double.',
        );
      }

      return RuleCatalog(
        schemaVersion: schemaVersion,
        rulesVersion: json['rulesVersion']! as String,
        rules: rules,
      );
    } on RuleConfigurationException {
      rethrow;
    } on Object catch (error) {
      throw RuleConfigurationException(
        'Configuration des règles invalide : $error',
      );
    }
  }
}

import 'dart:convert';

import 'package:flutter/services.dart';

import '../../domain/entities/reference_catalog.dart';

class AssetReferenceRepository {
  AssetReferenceRepository({AssetBundle? bundle})
    : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<ReferenceCatalog> load() async {
    final results = await Future.wait([
      _readOptions('assets/config/categories.json', 'categories'),
      _readOptions('assets/config/sites.json', 'sites'),
      _readOptions('assets/config/equipment_types.json', 'equipmentTypes'),
    ]);
    return ReferenceCatalog(
      categories: results[0],
      sites: results[1],
      equipmentTypes: results[2],
    );
  }

  Future<List<ReferenceOption>> _readOptions(String path, String key) async {
    final source = await _bundle.loadString(path);
    final json = jsonDecode(source) as Map<String, Object?>;
    return (json[key]! as List)
        .map((item) => ReferenceOption.fromJson(item! as Map<String, Object?>))
        .toList(growable: false);
  }
}

import 'package:isar/isar.dart';

/// Temporary compatibility facade for the legacy Isar repository.
///
/// The application is being migrated to Drift. Keeping this getter allows the
/// untouched legacy repository to remain analyzable until that migration is
/// complete, while failing loudly if it is accidentally used.
class AppDatabase {
  AppDatabase._();

  static Isar get isar => throw StateError(
        'The legacy Isar database is disabled while migrating to Drift.',
      );
}

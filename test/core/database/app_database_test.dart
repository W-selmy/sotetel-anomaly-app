import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_anomaly_manager/core/database/app_database.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  test('stores and reads a local user', () async {
    final createdAt = DateTime.utc(2026, 7, 29);

    await database
        .into(database.users)
        .insert(
          UsersCompanion.insert(
            id: 'user-1',
            loginId: 'admin',
            displayName: 'Administrateur',
            passwordHash: 'hash',
            passwordSalt: 'salt',
            role: 'admin',
            status: 'active',
            createdAtUtc: createdAt,
          ),
        );

    final user = await database.select(database.users).getSingle();

    expect(user.id, 'user-1');
    expect(user.loginId, 'admin');
    expect(user.role, 'admin');
    expect(user.createdAtUtc.toUtc(), createdAt);
  });

  test('starts with schema version one', () {
    expect(database.schemaVersion, 1);
  });
}

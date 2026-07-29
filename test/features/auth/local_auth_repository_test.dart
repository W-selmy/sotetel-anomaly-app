import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_anomaly_manager/core/database/app_database.dart';
import 'package:smart_anomaly_manager/core/security/password_hasher.dart';
import 'package:smart_anomaly_manager/features/auth/data/repositories/local_auth_repository.dart';
import 'package:smart_anomaly_manager/features/auth/domain/entities/app_user.dart';

void main() {
  late AppDatabase database;
  late LocalAuthRepository repository;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = LocalAuthRepository(
      database,
      PasswordHasher(
        algorithm: Argon2id(
          memory: 64,
          parallelism: 1,
          iterations: 1,
          hashLength: 16,
        ),
        random: Random(42),
      ),
      random: Random(7),
    );
  });

  tearDown(() async {
    await database.close();
  });

  test('first account becomes the active administrator', () async {
    final created = await repository.createFirstAdmin(
      loginId: 'Admin',
      displayName: 'Responsable',
      password: 'password-123',
    );

    expect(created.user.loginId, 'admin');
    expect(created.user.role, UserRole.admin);
    expect(created.user.status, UserStatus.active);
    expect(
      created.recoveryCode,
      matches(RegExp(r'^[A-Z2-9]{4}(-[A-Z2-9]{4}){3}$')),
    );
    expect(await repository.hasAnyUsers(), isTrue);
  });

  test('pending technician cannot login before approval', () async {
    await repository.createFirstAdmin(
      loginId: 'admin',
      displayName: 'Responsable',
      password: 'password-123',
    );
    final technician = await repository.registerTechnician(
      loginId: 'tech',
      displayName: 'Technicien',
      password: 'password-456',
    );

    await expectLater(
      repository.login(loginId: 'tech', password: 'password-456'),
      throwsA(
        isA<AuthException>().having(
          (error) => error.message,
          'message',
          contains('validation'),
        ),
      ),
    );

    await repository.login(loginId: 'admin', password: 'password-123');
    await repository.approveUser(technician.user.id);
    await repository.logout();

    final loggedIn = await repository.login(
      loginId: 'tech',
      password: 'password-456',
    );
    expect(loggedIn.status, UserStatus.active);
    expect(loggedIn.role, UserRole.technician);
  });

  test('rejects duplicate login identifiers', () async {
    await repository.createFirstAdmin(
      loginId: 'admin',
      displayName: 'Responsable',
      password: 'password-123',
    );

    await expectLater(
      repository.registerTechnician(
        loginId: 'ADMIN',
        displayName: 'Autre',
        password: 'password-456',
      ),
      throwsA(isA<AuthException>()),
    );
  });
}

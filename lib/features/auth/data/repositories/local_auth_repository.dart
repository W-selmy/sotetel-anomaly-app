import 'dart:math';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/app_database.dart' as db;
import '../../../../core/security/password_hasher.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/entities/created_account.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

class LocalAuthRepository implements AuthRepository {
  LocalAuthRepository(
    this._database,
    this._passwordHasher, {
    Uuid? uuid,
    Random? random,
  }) : _uuid = uuid ?? const Uuid(),
       _random = random ?? Random.secure();

  final db.AppDatabase _database;
  final PasswordHasher _passwordHasher;
  final Uuid _uuid;
  final Random _random;

  static const _recoveryAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  @override
  Future<bool> hasAnyUsers() async {
    final query = _database.select(_database.users)..limit(1);
    final row = await query.getSingleOrNull();
    return row != null;
  }

  @override
  Future<AppUser?> getCurrentUser() async {
    final session = await _database
        .select(_database.appSessions)
        .getSingleOrNull();
    if (session == null) {
      return null;
    }

    final query = _database.select(_database.users)
      ..where((table) => table.id.equals(session.userId));
    final user = await query.getSingleOrNull();
    return user == null ? null : _toDomain(user);
  }

  @override
  Stream<List<AppUser>> watchUsers() {
    final query = _database.select(_database.users)
      ..where((table) => table.status.equals(UserStatus.deleted.name).not())
      ..orderBy([(table) => OrderingTerm.asc(table.displayName)]);
    return query.watch().map(
      (rows) => rows.map(_toDomain).toList(growable: false),
    );
  }

  @override
  Future<CreatedAccount> createFirstAdmin({
    required String loginId,
    required String displayName,
    required String password,
  }) async {
    if (await hasAnyUsers()) {
      throw const AuthException('Le premier administrateur existe déjà.');
    }

    return _createAccount(
      loginId: loginId,
      displayName: displayName,
      password: password,
      role: UserRole.admin,
      status: UserStatus.active,
      approvedAtUtc: DateTime.now().toUtc(),
    );
  }

  @override
  Future<CreatedAccount> registerTechnician({
    required String loginId,
    required String displayName,
    required String password,
  }) {
    return _createAccount(
      loginId: loginId,
      displayName: displayName,
      password: password,
      role: UserRole.technician,
      status: UserStatus.pending,
    );
  }

  Future<CreatedAccount> _createAccount({
    required String loginId,
    required String displayName,
    required String password,
    required UserRole role,
    required UserStatus status,
    DateTime? approvedAtUtc,
  }) async {
    final normalizedLogin = _validateAndNormalize(
      loginId: loginId,
      displayName: displayName,
      password: password,
    );

    final existingQuery = _database.select(_database.users)
      ..where((table) => table.loginId.equals(normalizedLogin));
    if (await existingQuery.getSingleOrNull() != null) {
      throw const AuthException('Cet identifiant est déjà utilisé.');
    }

    final passwordDigest = await _passwordHasher.hash(password);
    final recoveryCode = _createRecoveryCode();
    final recoveryDigest = await _passwordHasher.hash(recoveryCode);
    final now = DateTime.now().toUtc();
    final id = _uuid.v4();

    await _database
        .into(_database.users)
        .insert(
          db.UsersCompanion.insert(
            id: id,
            loginId: normalizedLogin,
            displayName: displayName.trim(),
            passwordHash: passwordDigest.hash,
            passwordSalt: passwordDigest.salt,
            recoveryCodeHash: Value(recoveryDigest.hash),
            recoveryCodeSalt: Value(recoveryDigest.salt),
            role: role.name,
            status: status.name,
            createdAtUtc: now,
            approvedAtUtc: Value(approvedAtUtc),
          ),
        );

    final createdQuery = _database.select(_database.users)
      ..where((table) => table.id.equals(id));
    final created = await createdQuery.getSingle();

    return CreatedAccount(user: _toDomain(created), recoveryCode: recoveryCode);
  }

  @override
  Future<AppUser> login({
    required String loginId,
    required String password,
  }) async {
    final normalizedLogin = loginId.trim().toLowerCase();
    final query = _database.select(_database.users)
      ..where((table) => table.loginId.equals(normalizedLogin));
    final user = await query.getSingleOrNull();

    if (user == null ||
        !await _passwordHasher.verify(
          value: password,
          expectedHash: user.passwordHash,
          salt: user.passwordSalt,
        )) {
      throw const AuthException('Identifiant ou mot de passe incorrect.');
    }

    final status = UserStatus.values.byName(user.status);
    if (status == UserStatus.pending) {
      throw const AuthException(
        'Ce compte attend la validation d’un administrateur.',
      );
    }
    if (status == UserStatus.disabled || status == UserStatus.deleted) {
      throw const AuthException('Ce compte est désactivé ou supprimé.');
    }

    final now = DateTime.now().toUtc();
    await _database.transaction(() async {
      await _database.delete(_database.appSessions).go();
      await _database
          .into(_database.appSessions)
          .insert(
            db.AppSessionsCompanion.insert(
              userId: user.id,
              createdAtUtc: now,
              lastActivityAtUtc: now,
            ),
          );
      await (_database.update(_database.users)
            ..where((table) => table.id.equals(user.id)))
          .write(db.UsersCompanion(lastLoginAtUtc: Value(now)));
    });

    final refreshed = await query.getSingle();
    return _toDomain(refreshed);
  }

  @override
  Future<String> resetPasswordWithRecoveryCode({
    required String loginId,
    required String recoveryCode,
    required String newPassword,
  }) async {
    if (newPassword.length < 8) {
      throw const AuthException(
        'Le nouveau mot de passe doit contenir au moins 8 caractères.',
      );
    }
    final normalizedLogin = loginId.trim().toLowerCase();
    final query = _database.select(_database.users)
      ..where((table) => table.loginId.equals(normalizedLogin));
    final user = await query.getSingleOrNull();
    final recoveryHash = user?.recoveryCodeHash;
    final recoverySalt = user?.recoveryCodeSalt;
    final validCode =
        user != null &&
        recoveryHash != null &&
        recoverySalt != null &&
        await _passwordHasher.verify(
          value: recoveryCode.trim().toUpperCase(),
          expectedHash: recoveryHash,
          salt: recoverySalt,
        );
    if (!validCode) {
      throw const AuthException(
        'Identifiant ou code de récupération incorrect.',
      );
    }

    final passwordDigest = await _passwordHasher.hash(newPassword);
    final newRecoveryCode = _createRecoveryCode();
    final recoveryDigest = await _passwordHasher.hash(newRecoveryCode);
    await (_database.update(
      _database.users,
    )..where((table) => table.id.equals(user.id))).write(
      db.UsersCompanion(
        passwordHash: Value(passwordDigest.hash),
        passwordSalt: Value(passwordDigest.salt),
        recoveryCodeHash: Value(recoveryDigest.hash),
        recoveryCodeSalt: Value(recoveryDigest.salt),
      ),
    );
    return newRecoveryCode;
  }

  @override
  Future<void> logout() => _database.delete(_database.appSessions).go();

  @override
  Future<void> approveUser(String userId) async {
    final actor = await _requireCurrentUser();
    if (!actor.canApproveAccounts) {
      throw const AuthException(
        'Vous n’êtes pas autorisé à valider un compte.',
      );
    }

    final now = DateTime.now().toUtc();
    final affected =
        await (_database.update(
          _database.users,
        )..where((table) => table.id.equals(userId))).write(
          db.UsersCompanion(
            status: Value(UserStatus.active.name),
            approvedAtUtc: Value(now),
            approvedByUserId: Value(actor.id),
          ),
        );
    if (affected == 0) {
      throw const AuthException('Compte introuvable.');
    }
  }

  @override
  Future<void> grantApproverRole(String userId) async {
    final actor = await _requireCurrentUser();
    if (!actor.isAdmin) {
      throw const AuthException(
        'Seul un administrateur peut désigner un approbateur.',
      );
    }
    final affected =
        await (_database.update(
          _database.users,
        )..where((table) => table.id.equals(userId))).write(
          db.UsersCompanion(
            role: Value(UserRole.approver.name),
            status: Value(UserStatus.active.name),
            approvedAtUtc: Value(DateTime.now().toUtc()),
            approvedByUserId: Value(actor.id),
          ),
        );
    if (affected == 0) {
      throw const AuthException('Compte introuvable.');
    }
  }

  @override
  Future<void> promoteToAdmin(String userId) async {
    final actor = await _requireCurrentUser();
    if (!actor.isAdmin) {
      throw const AuthException(
        'Seul un administrateur peut désigner un successeur.',
      );
    }

    final affected =
        await (_database.update(
          _database.users,
        )..where((table) => table.id.equals(userId))).write(
          db.UsersCompanion(
            role: Value(UserRole.admin.name),
            status: Value(UserStatus.active.name),
            approvedAtUtc: Value(DateTime.now().toUtc()),
            approvedByUserId: Value(actor.id),
          ),
        );
    if (affected == 0) {
      throw const AuthException('Compte introuvable.');
    }
  }

  @override
  Future<void> deleteAccount(String userId) async {
    final actor = await _requireCurrentUser();
    if (!actor.isAdmin) {
      throw const AuthException(
        'Seul un administrateur peut supprimer un compte.',
      );
    }
    if (actor.id == userId) {
      throw const AuthException(
        'Vous ne pouvez pas supprimer le compte actuellement connecté.',
      );
    }

    final targetQuery = _database.select(_database.users)
      ..where((table) => table.id.equals(userId));
    final target = await targetQuery.getSingleOrNull();
    if (target == null || target.status == UserStatus.deleted.name) {
      throw const AuthException('Compte introuvable.');
    }

    if (target.role == UserRole.admin.name) {
      final otherAdminsQuery = _database.select(_database.users)
        ..where(
          (table) =>
              table.role.equals(UserRole.admin.name) &
              table.status.equals(UserStatus.active.name) &
              table.id.equals(userId).not(),
        );
      if ((await otherAdminsQuery.get()).isEmpty) {
        throw const AuthException(
          'Le dernier administrateur actif ne peut pas être supprimé.',
        );
      }
    }

    await (_database.update(_database.users)
          ..where((table) => table.id.equals(userId)))
        .write(db.UsersCompanion(status: Value(UserStatus.deleted.name)));
    await (_database.delete(
      _database.appSessions,
    )..where((table) => table.userId.equals(userId))).go();
  }

  Future<AppUser> _requireCurrentUser() async {
    final user = await getCurrentUser();
    if (user == null) {
      throw const AuthException('Aucune session active.');
    }
    return user;
  }

  String _validateAndNormalize({
    required String loginId,
    required String displayName,
    required String password,
  }) {
    final normalizedLogin = loginId.trim().toLowerCase();
    if (!RegExp(r'^[a-z0-9._-]{3,32}$').hasMatch(normalizedLogin)) {
      throw const AuthException(
        'L’identifiant doit contenir 3 à 32 caractères simples.',
      );
    }
    if (displayName.trim().length < 2) {
      throw const AuthException('Le nom affiché est trop court.');
    }
    if (password.length < 8) {
      throw const AuthException(
        'Le mot de passe doit contenir au moins 8 caractères.',
      );
    }
    return normalizedLogin;
  }

  String _createRecoveryCode() {
    final characters = List<String>.generate(
      16,
      (_) => _recoveryAlphabet[_random.nextInt(_recoveryAlphabet.length)],
    );
    return List.generate(
      4,
      (index) => characters.skip(index * 4).take(4).join(),
    ).join('-');
  }

  AppUser _toDomain(db.User user) {
    return AppUser(
      id: user.id,
      loginId: user.loginId,
      displayName: user.displayName,
      role: UserRole.values.byName(user.role),
      status: UserStatus.values.byName(user.status),
      createdAtUtc: user.createdAtUtc.toUtc(),
      approvedAtUtc: user.approvedAtUtc?.toUtc(),
      approvedByUserId: user.approvedByUserId,
      lastLoginAtUtc: user.lastLoginAtUtc?.toUtc(),
    );
  }
}

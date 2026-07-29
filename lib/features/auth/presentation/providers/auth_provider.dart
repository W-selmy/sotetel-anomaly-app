import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/database_provider.dart';
import '../../../../core/security/password_hasher.dart';
import '../../data/repositories/local_auth_repository.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/entities/created_account.dart';
import '../../domain/repositories/auth_repository.dart';

final passwordHasherProvider = Provider<PasswordHasher>((ref) {
  return PasswordHasher();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return LocalAuthRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(passwordHasherProvider),
  );
});

class AuthSnapshot {
  const AuthSnapshot({required this.hasUsers, required this.currentUser});

  final bool hasUsers;
  final AppUser? currentUser;

  bool get isAuthenticated => currentUser != null;
}

class AuthController extends AsyncNotifier<AuthSnapshot> {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  Future<AuthSnapshot> build() async {
    return AuthSnapshot(
      hasUsers: await _repository.hasAnyUsers(),
      currentUser: await _repository.getCurrentUser(),
    );
  }

  Future<CreatedAccount> createFirstAdmin({
    required String loginId,
    required String displayName,
    required String password,
  }) async {
    final account = await _repository.createFirstAdmin(
      loginId: loginId,
      displayName: displayName,
      password: password,
    );
    state = AsyncData(AuthSnapshot(hasUsers: true, currentUser: null));
    return account;
  }

  Future<CreatedAccount> registerTechnician({
    required String loginId,
    required String displayName,
    required String password,
  }) {
    return _repository.registerTechnician(
      loginId: loginId,
      displayName: displayName,
      password: password,
    );
  }

  Future<void> login({
    required String loginId,
    required String password,
  }) async {
    final user = await _repository.login(loginId: loginId, password: password);
    state = AsyncData(AuthSnapshot(hasUsers: true, currentUser: user));
  }

  Future<String> resetPasswordWithRecoveryCode({
    required String loginId,
    required String recoveryCode,
    required String newPassword,
  }) {
    return _repository.resetPasswordWithRecoveryCode(
      loginId: loginId,
      recoveryCode: recoveryCode,
      newPassword: newPassword,
    );
  }

  Future<void> logout() async {
    await _repository.logout();
    state = const AsyncData(AuthSnapshot(hasUsers: true, currentUser: null));
  }

  Future<void> approveUser(String userId) {
    return _repository.approveUser(userId);
  }

  Future<void> grantApproverRole(String userId) {
    return _repository.grantApproverRole(userId);
  }

  Future<void> promoteToAdmin(String userId) {
    return _repository.promoteToAdmin(userId);
  }

  Future<void> deleteAccount(String userId) {
    return _repository.deleteAccount(userId);
  }
}

final authControllerProvider =
    AsyncNotifierProvider<AuthController, AuthSnapshot>(AuthController.new);

final usersProvider = StreamProvider<List<AppUser>>((ref) {
  return ref.watch(authRepositoryProvider).watchUsers();
});

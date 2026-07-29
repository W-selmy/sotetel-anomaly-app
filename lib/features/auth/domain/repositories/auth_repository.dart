import '../entities/app_user.dart';
import '../entities/created_account.dart';

abstract class AuthRepository {
  Future<bool> hasAnyUsers();

  Future<AppUser?> getCurrentUser();

  Stream<List<AppUser>> watchUsers();

  Future<CreatedAccount> createFirstAdmin({
    required String loginId,
    required String displayName,
    required String password,
  });

  Future<CreatedAccount> registerTechnician({
    required String loginId,
    required String displayName,
    required String password,
  });

  Future<AppUser> login({required String loginId, required String password});

  Future<void> logout();

  Future<void> approveUser(String userId);

  Future<void> promoteToAdmin(String userId);
}

import 'app_user.dart';

class CreatedAccount {
  const CreatedAccount({required this.user, required this.recoveryCode});

  final AppUser user;
  final String recoveryCode;
}

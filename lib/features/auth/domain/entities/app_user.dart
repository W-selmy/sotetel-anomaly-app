enum UserRole {
  admin,
  approver,
  technician;

  String get label => switch (this) {
    UserRole.admin => 'Administrateur',
    UserRole.approver => 'Approbateur',
    UserRole.technician => 'Technicien',
  };
}

enum UserStatus {
  pending,
  active,
  disabled,
  deleted;

  String get label => switch (this) {
    UserStatus.pending => 'En attente',
    UserStatus.active => 'Actif',
    UserStatus.disabled => 'Désactivé',
    UserStatus.deleted => 'Supprimé',
  };
}

class AppUser {
  const AppUser({
    required this.id,
    required this.loginId,
    required this.displayName,
    required this.role,
    required this.status,
    required this.createdAtUtc,
    this.approvedAtUtc,
    this.approvedByUserId,
    this.lastLoginAtUtc,
  });

  final String id;
  final String loginId;
  final String displayName;
  final UserRole role;
  final UserStatus status;
  final DateTime createdAtUtc;
  final DateTime? approvedAtUtc;
  final String? approvedByUserId;
  final DateTime? lastLoginAtUtc;

  bool get canApproveAccounts =>
      role == UserRole.admin || role == UserRole.approver;

  bool get isAdmin => role == UserRole.admin;
}

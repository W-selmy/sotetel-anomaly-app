import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/database_provider.dart';
import '../../../../core/services/backup_service.dart';
import '../../../anomaly/presentation/providers/anomaly_provider.dart';
import '../../../auth/data/repositories/local_auth_repository.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../rules/presentation/providers/rule_provider.dart';

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(ref.watch(appDatabaseProvider));
});

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider).valueOrNull;
    final currentUser = auth?.currentUser;
    final users = ref.watch(usersProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      children: [
        Text('Paramètres', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 16),
        if (currentUser != null)
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                child: Text(
                  currentUser.displayName.characters.first.toUpperCase(),
                ),
              ),
              title: Text(currentUser.displayName),
              subtitle: Text(
                '${currentUser.loginId} • ${currentUser.role.label}',
              ),
              trailing: Chip(label: Text(currentUser.status.label)),
            ),
          ),
        const SizedBox(height: 24),
        if (currentUser?.canApproveAccounts ?? false) ...[
          Text(
            'Gestion des comptes',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          users.when(
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              ),
            ),
            error: (error, stackTrace) => const Card(
              child: ListTile(
                leading: Icon(Icons.error_outline),
                title: Text('Impossible de charger les comptes'),
              ),
            ),
            data: (items) => Column(
              children: [
                for (final user in items)
                  _UserTile(user: user, currentUser: currentUser!),
              ],
            ),
          ),
        ],
        const SizedBox(height: 24),
        Text('Données locales', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.backup_outlined),
                title: const Text('Créer une sauvegarde'),
                subtitle: const Text(
                  'Fichier ZIP Android : comptes, anomalies et photos',
                ),
                trailing: const Icon(Icons.ios_share_outlined),
                enabled: currentUser?.isAdmin ?? false,
                onTap: () => _exportBackup(context, ref),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.settings_backup_restore),
                title: const Text('Restaurer une sauvegarde'),
                subtitle: const Text(
                  'Remplace toutes les données locales de cet appareil',
                ),
                trailing: const Icon(Icons.chevron_right),
                enabled: currentUser?.isAdmin ?? false,
                onTap: () => _restoreBackup(context, ref),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.rule_folder_outlined),
                title: const Text('Règles de recommandation'),
                subtitle: const Text('Configuration locale versionnée'),
                trailing: const Icon(Icons.info_outline),
                onTap: () => _showRulesInfo(context, ref),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _exportBackup(BuildContext context, WidgetRef ref) async {
    try {
      final result = await ref.read(backupServiceProvider).exportAndShare();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Sauvegarde créée : ${result.anomalyCount} anomalies et '
              '${result.photoCount} photos.',
            ),
          ),
        );
      }
    } on BackupException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message)));
      }
    }
  }

  Future<void> _restoreBackup(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.warning_amber_rounded),
        title: const Text('Remplacer les données locales ?'),
        content: const Text(
          'La restauration remplace tous les comptes et toutes les anomalies '
          'de cet appareil. Une nouvelle connexion sera nécessaire. '
          'Créez d’abord une sauvegarde de sécurité.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Choisir le fichier'),
          ),
        ],
      ),
    );
    if (!(confirmed ?? false)) return;

    try {
      final result = await ref.read(backupServiceProvider).pickAndRestore();
      if (result == null) return;
      ref.invalidate(activeAnomaliesProvider);
      ref.invalidate(archivedAnomaliesProvider);
      ref.invalidate(usersProvider);
      ref.invalidate(authControllerProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Restauration terminée : ${result.anomalyCount} anomalies.',
            ),
          ),
        );
      }
    } on BackupException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message)));
      }
    }
  }

  Future<void> _showRulesInfo(BuildContext context, WidgetRef ref) async {
    final catalog = await ref.read(ruleCatalogProvider.future);
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.rule_folder_outlined),
        title: const Text('Moteur de recommandations'),
        content: Text(
          '${catalog.rules.where((rule) => rule.enabled).length} règles '
          'actives\nVersion ${catalog.rulesVersion}\n\n'
          'Le calcul est déterministe et fonctionne entièrement hors ligne.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }
}

class _UserTile extends ConsumerWidget {
  const _UserTile({required this.user, required this.currentUser});

  final AppUser user;
  final AppUser currentUser;

  Future<void> _run(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    try {
      await action();
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Compte mis à jour.')));
      }
    } on AuthException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message)));
      }
    }
  }

  Future<void> _confirmAdminPromotion(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.admin_panel_settings_outlined),
        title: const Text('Étape 1 sur 2 — Choix du successeur'),
        content: Text(
          'Vous allez donner tous les droits administrateur à '
          '${user.displayName} (ID : ${user.loginId}).\n\n'
          'Ce compte pourra gérer les utilisateurs, les sauvegardes et '
          'l’archivage des anomalies.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Continuer'),
          ),
        ],
      ),
    );
    if (!(accepted ?? false) || !context.mounted) return;

    final confirmationController = TextEditingController();
    var identifierMatches = false;
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          icon: const Icon(Icons.verified_user_outlined),
          title: const Text('Étape 2 sur 2 — Confirmation'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pour confirmer, saisissez exactement l’identifiant '
                '« ${user.loginId} ».',
              ),
              const SizedBox(height: 16),
              TextField(
                controller: confirmationController,
                autocorrect: false,
                decoration: const InputDecoration(
                  labelText: 'Identifiant du futur administrateur',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
                onChanged: (value) {
                  setDialogState(
                    () => identifierMatches =
                        value.trim().toLowerCase() ==
                        user.loginId.toLowerCase(),
                  );
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: identifierMatches
                  ? () => Navigator.pop(dialogContext, true)
                  : null,
              child: const Text('Confirmer le successeur'),
            ),
          ],
        ),
      ),
    );
    confirmationController.dispose();
    if ((confirmed ?? false) && context.mounted) {
      await _run(
        context,
        () => ref.read(authControllerProvider.notifier).promoteToAdmin(user.id),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCurrent = user.id == currentUser.id;

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Text(user.displayName.characters.first.toUpperCase()),
        ),
        title: Text(user.displayName),
        subtitle: Text(
          '${user.loginId} • ${user.role.label} • ${user.status.label}',
        ),
        trailing: Wrap(
          spacing: 4,
          children: [
            if (user.status == UserStatus.pending)
              IconButton(
                tooltip: 'Approuver',
                onPressed: () => _run(
                  context,
                  () => ref
                      .read(authControllerProvider.notifier)
                      .approveUser(user.id),
                ),
                icon: const Icon(Icons.check_circle_outline),
              ),
            if (currentUser.isAdmin &&
                user.role == UserRole.technician &&
                user.status == UserStatus.active &&
                !isCurrent)
              IconButton(
                tooltip: 'Autoriser la validation des comptes',
                onPressed: () => _run(
                  context,
                  () => ref
                      .read(authControllerProvider.notifier)
                      .grantApproverRole(user.id),
                ),
                icon: const Icon(Icons.verified_user_outlined),
              ),
            if (currentUser.isAdmin && !user.isAdmin && !isCurrent)
              IconButton(
                tooltip: 'Promouvoir administrateur',
                onPressed: () => _confirmAdminPromotion(context, ref),
                icon: const Icon(Icons.admin_panel_settings_outlined),
              ),
          ],
        ),
      ),
    );
  }
}

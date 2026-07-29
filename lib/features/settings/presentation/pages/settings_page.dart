import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/data/repositories/local_auth_repository.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider).valueOrNull;
    final currentUser = auth?.currentUser;
    final users = ref.watch(usersProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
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
        const Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.backup_outlined),
                title: Text('Sauvegarde et restauration'),
                subtitle: Text('Prévue dans une prochaine phase'),
                trailing: Icon(Icons.chevron_right),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.rule_folder_outlined),
                title: Text('Règles de recommandation'),
                subtitle: Text('Configuration locale versionnée'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
      ],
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
            if (currentUser.isAdmin && !user.isAdmin && !isCurrent)
              IconButton(
                tooltip: 'Promouvoir administrateur',
                onPressed: () => _run(
                  context,
                  () => ref
                      .read(authControllerProvider.notifier)
                      .promoteToAdmin(user.id),
                ),
                icon: const Icon(Icons.admin_panel_settings_outlined),
              ),
          ],
        ),
      ),
    );
  }
}

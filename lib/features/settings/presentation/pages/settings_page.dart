import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_strings.dart';
import '../../../../core/database/database_provider.dart';
import '../../../../core/services/backup_service.dart';
import '../../../auth/data/repositories/local_auth_repository.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../rules/presentation/providers/rule_provider.dart';
import '../providers/app_preferences_provider.dart';
import 'about_page.dart';

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(ref.watch(appDatabaseProvider));
});

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppStrings.of(context);
    final auth = ref.watch(authControllerProvider).valueOrNull;
    final currentUser = auth?.currentUser;
    final users = ref.watch(usersProvider);
    final preferences =
        ref.watch(appPreferencesProvider).valueOrNull ??
        AppPreferences.defaults;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      children: [
        Text(
          strings.text('settings'),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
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
                '${currentUser.loginId} • '
                '${strings.text('role_${currentUser.role.name}')}',
              ),
              trailing: Chip(
                label: Text(
                  strings.text('userStatus_${currentUser.status.name}'),
                ),
              ),
            ),
          ),
        const SizedBox(height: 24),
        if (currentUser?.canApproveAccounts ?? false) ...[
          Text(
            strings.text('accountManagement'),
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
            data: (items) {
              final administrators = items
                  .where((user) => user.role == UserRole.admin)
                  .toList(growable: false);
              final technicalTeam = items
                  .where((user) => user.role != UserRole.admin)
                  .toList(growable: false);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _GroupHeader(
                    icon: Icons.admin_panel_settings,
                    title: strings.text('administrators'),
                    count: administrators.length,
                  ),
                  for (final user in administrators)
                    _UserTile(user: user, currentUser: currentUser!),
                  const SizedBox(height: 14),
                  _GroupHeader(
                    icon: Icons.engineering_outlined,
                    title: strings.text('technicalTeam'),
                    count: technicalTeam.length,
                  ),
                  for (final user in technicalTeam)
                    _UserTile(user: user, currentUser: currentUser!),
                ],
              );
            },
          ),
        ],
        const SizedBox(height: 24),
        Text(
          strings.text('appearance'),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(
                  preferences.themeMode == ThemeMode.dark
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                ),
                title: Text(strings.text('theme')),
                subtitle: Text(
                  strings.text(
                    preferences.themeMode == ThemeMode.dark
                        ? 'themeDark'
                        : 'themeLight',
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _selectTheme(context, ref),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(strings.text('language')),
                subtitle: Text(_languageLabel(strings, preferences.language)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _selectLanguage(context, ref),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          strings.text('localData'),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.backup_outlined),
                title: Text(strings.text('createBackup')),
                subtitle: Text(strings.text('backupSubtitle')),
                trailing: const Icon(Icons.ios_share_outlined),
                enabled: currentUser?.isAdmin ?? false,
                onTap: () => _exportBackup(context, ref),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.rule_folder_outlined),
                title: Text(strings.text('recommendationRules')),
                subtitle: Text(strings.text('rulesSubtitle')),
                trailing: const Icon(Icons.info_outline),
                onTap: () => _showRulesInfo(context, ref),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(strings.text('about')),
                subtitle: Text(strings.text('aboutSubtitle')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const AboutPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _languageLabel(AppStrings strings, AppLanguage language) {
    return switch (language) {
      AppLanguage.french => strings.text('french'),
      AppLanguage.english => strings.text('english'),
      AppLanguage.arabic => strings.text('arabic'),
    };
  }

  Future<void> _selectTheme(BuildContext context, WidgetRef ref) async {
    final strings = AppStrings.of(context);
    final selected = await showDialog<ThemeMode>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: Text(strings.text('theme')),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dialogContext, ThemeMode.light),
            child: ListTile(
              leading: const Icon(Icons.light_mode_outlined),
              title: Text(strings.text('themeLight')),
            ),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dialogContext, ThemeMode.dark),
            child: ListTile(
              leading: const Icon(Icons.dark_mode_outlined),
              title: Text(strings.text('themeDark')),
            ),
          ),
        ],
      ),
    );
    if (selected != null) {
      await ref.read(appPreferencesProvider.notifier).setThemeMode(selected);
    }
  }

  Future<void> _selectLanguage(BuildContext context, WidgetRef ref) async {
    final strings = AppStrings.of(context);
    final selected = await showDialog<AppLanguage>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: Text(strings.text('language')),
        children: [
          for (final language in AppLanguage.values)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(dialogContext, language),
              child: ListTile(
                leading: const Icon(Icons.translate),
                title: Text(_languageLabel(strings, language)),
              ),
            ),
        ],
      ),
    );
    if (selected != null) {
      await ref.read(appPreferencesProvider.notifier).setLanguage(selected);
    }
  }

  Future<void> _exportBackup(BuildContext context, WidgetRef ref) async {
    try {
      final result = await ref.read(backupServiceProvider).exportAndShare();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'ZIP créé : ${result.anomalyCount} anomalies et '
              '${result.photoCount} photos.',
            ),
          ),
        );
      }
    } on Object catch (error) {
      if (context.mounted) {
        final message = error is BackupException
            ? error.message
            : 'Impossible de créer la sauvegarde ZIP.';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    }
  }

  Future<void> _showRulesInfo(BuildContext context, WidgetRef ref) async {
    final catalog = await ref.read(ruleCatalogProvider.future);
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.rule_folder_outlined),
        title: const Text('Moteur de recommandations'),
        content: Text(
          '${catalog.rules.where((rule) => rule.enabled).length} règles '
          'actives\nVersion ${catalog.rulesVersion}\n\n'
          'Le calcul est déterministe et fonctionne entièrement hors ligne.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(AppStrings.of(context).text('close')),
          ),
        ],
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({
    required this.icon,
    required this.title,
    required this.count,
  });

  final IconData icon;
  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 4),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          Badge(label: Text('$count')),
        ],
      ),
    );
  }
}

enum _UserAction { approve, grantApprover, promoteAdmin, delete }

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

  Future<void> _deleteAccount(BuildContext context, WidgetRef ref) async {
    final strings = AppStrings.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(
          Icons.delete_forever_outlined,
          color: Theme.of(context).colorScheme.error,
        ),
        title: Text(strings.text('deleteAccount')),
        content: Text(
          _localized(
            context,
            french:
                'Supprimer ${user.displayName} (ID : ${user.loginId}) ? '
                'Le compte ne pourra plus se connecter. Son nom restera '
                'associé aux anomalies déjà créées.',
            english:
                'Delete ${user.displayName} (ID: ${user.loginId})? '
                'The account will no longer be able to sign in. Its name '
                'will remain attached to existing anomalies.',
            arabic:
                'هل تريد حذف ${user.displayName} '
                '(المعرف: ${user.loginId})؟ لن يتمكن الحساب من تسجيل '
                'الدخول وسيبقى اسمه مرتبطاً بالأعطال السابقة.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(strings.text('cancel')),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(strings.text('delete')),
          ),
        ],
      ),
    );
    if ((confirmed ?? false) && context.mounted) {
      await _run(
        context,
        () => ref.read(authControllerProvider.notifier).deleteAccount(user.id),
      );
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
    final strings = AppStrings.of(context);
    final isCurrent = user.id == currentUser.id;
    final actions = <_UserAction>[
      if (user.status == UserStatus.pending) _UserAction.approve,
      if (currentUser.isAdmin &&
          user.role == UserRole.technician &&
          user.status == UserStatus.active &&
          !isCurrent)
        _UserAction.grantApprover,
      if (currentUser.isAdmin && !user.isAdmin && !isCurrent)
        _UserAction.promoteAdmin,
      if (currentUser.isAdmin && !isCurrent) _UserAction.delete,
    ];

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Text(user.displayName.characters.first.toUpperCase()),
        ),
        title: Row(
          children: [
            Expanded(child: Text(user.displayName)),
            if (isCurrent)
              const Padding(
                padding: EdgeInsetsDirectional.only(start: 6),
                child: Icon(Icons.check_circle, size: 18),
              ),
          ],
        ),
        subtitle: Text(
          '${user.loginId} • ${strings.text('role_${user.role.name}')} • '
          '${strings.text('userStatus_${user.status.name}')}',
        ),
        trailing: actions.isEmpty
            ? null
            : PopupMenuButton<_UserAction>(
                tooltip: 'Actions',
                onSelected: (action) async {
                  switch (action) {
                    case _UserAction.approve:
                      await _run(
                        context,
                        () => ref
                            .read(authControllerProvider.notifier)
                            .approveUser(user.id),
                      );
                    case _UserAction.grantApprover:
                      await _run(
                        context,
                        () => ref
                            .read(authControllerProvider.notifier)
                            .grantApproverRole(user.id),
                      );
                    case _UserAction.promoteAdmin:
                      await _confirmAdminPromotion(context, ref);
                    case _UserAction.delete:
                      await _deleteAccount(context, ref);
                  }
                },
                itemBuilder: (context) => [
                  for (final action in actions)
                    PopupMenuItem(
                      value: action,
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          _actionIcon(action),
                          color: action == _UserAction.delete
                              ? Theme.of(context).colorScheme.error
                              : null,
                        ),
                        title: Text(
                          _actionLabel(strings, action),
                          style: action == _UserAction.delete
                              ? TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                )
                              : null,
                        ),
                      ),
                    ),
                ],
              ),
      ),
    );
  }

  IconData _actionIcon(_UserAction action) {
    return switch (action) {
      _UserAction.approve => Icons.check_circle_outline,
      _UserAction.grantApprover => Icons.verified_user_outlined,
      _UserAction.promoteAdmin => Icons.admin_panel_settings_outlined,
      _UserAction.delete => Icons.delete_outline,
    };
  }

  String _actionLabel(AppStrings strings, _UserAction action) {
    return switch (action) {
      _UserAction.approve => strings.text('approve'),
      _UserAction.grantApprover => strings.text('grantApproval'),
      _UserAction.promoteAdmin => strings.text('promoteAdmin'),
      _UserAction.delete => strings.text('deleteAccount'),
    };
  }
}

String _localized(
  BuildContext context, {
  required String french,
  required String english,
  required String arabic,
}) {
  return switch (Localizations.localeOf(context).languageCode) {
    'en' => english,
    'ar' => arabic,
    _ => french,
  };
}

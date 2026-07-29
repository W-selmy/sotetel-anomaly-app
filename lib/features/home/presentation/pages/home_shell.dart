import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../anomaly/presentation/pages/anomaly_list_page.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../exports/presentation/pages/export_page.dart';
import '../../../history/presentation/pages/history_page.dart';
import '../../../settings/presentation/pages/settings_page.dart';

import '../providers/navigation_provider.dart';
import '../widgets/app_bottom_navigation.dart';
import 'dashboard_page.dart';

class HomeShellPage extends ConsumerWidget {
  const HomeShellPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(navigationIndexProvider);

    final pages = const [
      DashboardPage(),
      AnomalyListPage(),
      HistoryPage(),
      ExportPage(),
      SettingsPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Anomaly Manager'),
        actions: [
          IconButton(
            tooltip: 'Se déconnecter',
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Se déconnecter ?'),
                  content: const Text(
                    'Vous devrez saisir de nouveau votre mot de passe.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: const Text('Annuler'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: const Text('Se déconnecter'),
                    ),
                  ],
                ),
              );
              if (confirmed ?? false) {
                await ref.read(authControllerProvider.notifier).logout();
              }
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: IndexedStack(index: index, children: pages),

      bottomNavigationBar: const AppBottomNavigation(),
    );
  }
}

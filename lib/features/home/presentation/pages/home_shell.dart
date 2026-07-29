import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_strings.dart';
import '../../../anomaly/presentation/pages/anomaly_list_page.dart';
import '../../../anomaly/presentation/pages/create_anomaly_page.dart';
import '../../../archive/presentation/pages/archive_page.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../settings/presentation/pages/settings_page.dart';

import '../providers/navigation_provider.dart';
import '../widgets/app_bottom_navigation.dart';
import 'dashboard_page.dart';

class HomeShellPage extends ConsumerWidget {
  const HomeShellPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(navigationIndexProvider);
    final strings = AppStrings.of(context);

    final pages = const [
      DashboardPage(),
      AnomalyListPage(),
      ArchivePage(),
      SettingsPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Anomaly Manager'),
        actions: [
          IconButton(
            tooltip: strings.text('logout'),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(strings.text('logoutTitle')),
                  content: Text(strings.text('logoutMessage')),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: Text(strings.text('cancel')),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: Text(strings.text('logout')),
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

      floatingActionButton: index == 1
          ? FloatingActionButton.extended(
              onPressed: () async {
                final created = await Navigator.of(context).push<bool>(
                  MaterialPageRoute<bool>(
                    builder: (_) => const CreateAnomalyPage(),
                  ),
                );
                if ((created ?? false) && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Anomalie enregistrée.')),
                  );
                }
              },
              icon: const Icon(Icons.add),
              label: Text(strings.text('newAnomaly')),
            )
          : null,
      bottomNavigationBar: const AppBottomNavigation(),
    );
  }
}

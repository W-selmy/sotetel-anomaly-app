import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/navigation_provider.dart';

class AppBottomNavigation extends ConsumerWidget {
  const AppBottomNavigation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(navigationIndexProvider);

    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (value) {
        ref.read(navigationIndexProvider.notifier).state = value;
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.dashboard_outlined),
          selectedIcon: Icon(Icons.dashboard),
          label: "Dashboard",
        ),
        NavigationDestination(
          icon: Icon(Icons.warning_amber_outlined),
          selectedIcon: Icon(Icons.warning),
          label: "Anomalies",
        ),
        NavigationDestination(
          icon: Icon(Icons.history),
          label: "History",
        ),
        NavigationDestination(
          icon: Icon(Icons.upload_file),
          label: "Export",
        ),
        NavigationDestination(
          icon: Icon(Icons.settings),
          label: "Settings",
        ),
      ],
    );
  }
}
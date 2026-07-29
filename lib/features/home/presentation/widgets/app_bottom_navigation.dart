import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_strings.dart';
import '../providers/navigation_provider.dart';

class AppBottomNavigation extends ConsumerWidget {
  const AppBottomNavigation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(navigationIndexProvider);
    final strings = AppStrings.of(context);

    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (value) {
        ref.read(navigationIndexProvider.notifier).state = value;
      },
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.dashboard_outlined),
          selectedIcon: const Icon(Icons.dashboard),
          label: strings.text('dashboard'),
        ),
        NavigationDestination(
          icon: const Icon(Icons.warning_amber_outlined),
          selectedIcon: const Icon(Icons.warning),
          label: strings.text('anomalies'),
        ),
        NavigationDestination(
          icon: const Icon(Icons.inventory_2_outlined),
          selectedIcon: const Icon(Icons.inventory_2),
          label: strings.text('archives'),
        ),
        NavigationDestination(
          icon: const Icon(Icons.settings),
          label: strings.text('settings'),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_strings.dart';
import '../../../anomaly/presentation/providers/anomaly_provider.dart';
import '../../../anomaly/presentation/widgets/anomaly_card.dart';

class ArchivePage extends ConsumerWidget {
  const ArchivePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppStrings.of(context);
    final archived = ref.watch(archivedAnomaliesProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(archivedAnomaliesProvider);
        await ref.read(archivedAnomaliesProvider.future);
      },
      child: archived.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 120),
            const Icon(Icons.cloud_off_outlined, size: 56),
            const SizedBox(height: 16),
            Center(child: Text(strings.text('archivesError'))),
          ],
        ),
        data: (items) {
          if (items.isEmpty) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(24),
              children: [
                const SizedBox(height: 120),
                Icon(
                  Icons.inventory_2_outlined,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  strings.text('noArchived'),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(strings.text('archivesHint'), textAlign: TextAlign.center),
              ],
            );
          }

          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            children: [
              Text(
                '${items.length} ${strings.text('archivedAnomalies')}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              for (final anomaly in items) AnomalyCard(anomaly: anomaly),
            ],
          );
        },
      ),
    );
  }
}

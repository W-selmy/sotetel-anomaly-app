import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_strings.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../shared/enums/anomaly_status.dart';
import '../../../../shared/enums/criticality.dart';
import '../../../anomaly/presentation/providers/anomaly_provider.dart';
import '../../../anomaly/presentation/widgets/anomaly_card.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../rules/presentation/providers/rule_provider.dart';
import '../providers/navigation_provider.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppStrings.of(context);
    final active = ref.watch(activeAnomaliesProvider);
    final archived = ref.watch(archivedAnomaliesProvider);
    final user = ref.watch(authControllerProvider).valueOrNull?.currentUser;
    final references = ref.watch(referenceCatalogProvider).valueOrNull;
    final categoryLabels = {
      for (final option in references?.categories ?? const [])
        option.id: option.label,
    };

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(activeAnomaliesProvider);
        ref.invalidate(archivedAnomaliesProvider);
        await Future.wait([
          ref.read(activeAnomaliesProvider.future),
          ref.read(archivedAnomaliesProvider.future),
        ]);
      },
      child: active.when(
        loading: () => const _ScrollableLoader(),
        error: (error, stackTrace) => const _DashboardError(),
        data: (activeItems) => archived.when(
          loading: () => const _ScrollableLoader(),
          error: (error, stackTrace) => const _DashboardError(),
          data: (archivedItems) {
            final urgent = activeItems
                .where(
                  (item) =>
                      item.criticality == Criticality.critical ||
                      item.criticality == Criticality.high,
                )
                .length;
            final inProgress = activeItems
                .where((item) => item.status == AnomalyStatus.inProgress)
                .length;
            final awaitingArchive = activeItems
                .where(
                  (item) =>
                      item.status == AnomalyStatus.resolved ||
                      item.status == AnomalyStatus.closed,
                )
                .length;
            final statusCounts = {
              for (final status in AnomalyStatus.values)
                if (status != AnomalyStatus.archived)
                  status: activeItems
                      .where((item) => item.status == status)
                      .length,
            };
            final categoryCounts = <String, int>{};
            for (final item in activeItems) {
              categoryCounts.update(
                item.category,
                (value) => value + 1,
                ifAbsent: () => 1,
              );
            }
            final categories = categoryCounts.entries.toList()
              ..sort((a, b) => b.value.compareTo(a.value));

            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 96),
              children: [
                _DashboardHeader(
                  displayName: user?.displayName ?? 'Technicien',
                  lastUpdated: DateTime.now(),
                ),
                const SizedBox(height: 18),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 700 ? 4 : 2;
                    return GridView.count(
                      crossAxisCount: columns,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: columns == 4 ? 1.55 : 1.32,
                      children: [
                        _KpiCard(
                          label: strings.text('activeAnomalies'),
                          value: activeItems.length,
                          icon: Icons.warning_amber_rounded,
                          color: AppColors.info,
                        ),
                        _KpiCard(
                          label: strings.text('highPriority'),
                          value: urgent,
                          icon: Icons.priority_high_rounded,
                          color: AppColors.error,
                        ),
                        _KpiCard(
                          label: strings.text('processing'),
                          value: inProgress,
                          icon: Icons.engineering_outlined,
                          color: const Color(0xFF7C3AED),
                        ),
                        _KpiCard(
                          label: strings.text('toArchive'),
                          value: awaitingArchive,
                          icon: Icons.task_alt,
                          color: AppColors.success,
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                _DashboardSection(
                  title: strings.text('statusDistribution'),
                  subtitle:
                      '${activeItems.length} ${strings.text('activeRecords')}',
                  child: _StatusDistribution(
                    counts: statusCounts,
                    total: activeItems.length,
                  ),
                ),
                const SizedBox(height: 12),
                _DashboardSection(
                  title: strings.text('mainCategories'),
                  subtitle: strings.text('activeVolume'),
                  child: categories.isEmpty
                      ? _InlineEmpty(message: strings.text('noCategoryData'))
                      : Column(
                          children: [
                            for (final entry in categories.take(5))
                              _CategoryBar(
                                label: categoryLabels[entry.key] ?? entry.key,
                                value: entry.value,
                                maximum: categories.first.value,
                              ),
                          ],
                        ),
                ),
                const SizedBox(height: 12),
                _DashboardSection(
                  title: strings.text('recentActivity'),
                  subtitle:
                      '${archivedItems.length} '
                      '${strings.text('archivedRecords')}',
                  trailing: TextButton(
                    onPressed: () {
                      ref.read(navigationIndexProvider.notifier).state = 1;
                    },
                    child: Text(strings.text('seeAll')),
                  ),
                  child: activeItems.isEmpty
                      ? _InlineEmpty(message: strings.text('dashboardEmpty'))
                      : Column(
                          children: [
                            for (final item in activeItems.take(3))
                              AnomalyCard(anomaly: item),
                          ],
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({
    required this.displayName,
    required this.lastUpdated,
  });

  final String displayName;
  final DateTime lastUpdated;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${strings.text('hello')}, $displayName',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                strings.text('operationalView'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        Tooltip(
          message: 'Données stockées uniquement sur cet appareil',
          child: Chip(
            avatar: const Icon(Icons.offline_bolt_outlined, size: 18),
            label: Text(
              '${strings.text('local')} • '
              '${lastUpdated.hour.toString().padLeft(2, '0')}:'
              '${lastUpdated.minute.toString().padLeft(2, '0')}',
            ),
          ),
        ),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final int value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            Text(
              '$value',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
            ),
            Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardSection extends StatelessWidget {
  const _DashboardSection({
    required this.title,
    required this.subtitle,
    required this.child,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 18),
            child,
          ],
        ),
      ),
    );
  }
}

class _StatusDistribution extends StatelessWidget {
  const _StatusDistribution({required this.counts, required this.total});

  final Map<AnomalyStatus, int> counts;
  final int total;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final colors = <AnomalyStatus, Color>{
      AnomalyStatus.newAnomaly: AppColors.info,
      AnomalyStatus.inProgress: const Color(0xFF7C3AED),
      AnomalyStatus.resolved: AppColors.success,
      AnomalyStatus.closed: const Color(0xFF64748B),
    };
    if (total == 0) {
      return _InlineEmpty(message: strings.text('noActiveAnomaly'));
    }
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Row(
            children: [
              for (final entry in counts.entries)
                if (entry.value > 0)
                  Expanded(
                    flex: entry.value,
                    child: Container(height: 14, color: colors[entry.key]),
                  ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 16,
          runSpacing: 10,
          children: [
            for (final entry in counts.entries)
              _LegendItem(
                color: colors[entry.key]!,
                label: strings.text('status_${entry.key.name}'),
                value: entry.value,
              ),
          ],
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.color,
    required this.label,
    required this.value,
  });

  final Color color;
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text('$label ($value)'),
      ],
    );
  }
}

class _CategoryBar extends StatelessWidget {
  const _CategoryBar({
    required this.label,
    required this.value,
    required this.maximum,
  });

  final String label;
  final int value;
  final int maximum;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text('$value', style: Theme.of(context).textTheme.labelLarge),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: maximum == 0 ? 0 : value / maximum,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
          ),
        ],
      ),
    );
  }
}

class _InlineEmpty extends StatelessWidget {
  const _InlineEmpty({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.inbox_outlined),
          const SizedBox(width: 10),
          Expanded(child: Text(message)),
        ],
      ),
    );
  }
}

class _ScrollableLoader extends StatelessWidget {
  const _ScrollableLoader();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: const [
        SizedBox(height: 180),
        Center(child: CircularProgressIndicator()),
      ],
    );
  }
}

class _DashboardError extends StatelessWidget {
  const _DashboardError();

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 140),
        const Icon(Icons.error_outline, size: 56),
        const SizedBox(height: 12),
        Center(child: Text(strings.text('dashboardError'))),
      ],
    );
  }
}

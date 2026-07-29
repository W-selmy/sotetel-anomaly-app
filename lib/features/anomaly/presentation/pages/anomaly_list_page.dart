import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_strings.dart';
import '../../../../shared/enums/anomaly_status.dart';
import '../../../../shared/enums/criticality.dart';
import '../../domain/entities/anomaly.dart';
import '../providers/anomaly_provider.dart';
import '../widgets/anomaly_card.dart';
import '../widgets/anomaly_empty_state.dart';

class AnomalyListPage extends ConsumerStatefulWidget {
  const AnomalyListPage({super.key});

  @override
  ConsumerState<AnomalyListPage> createState() => _AnomalyListPageState();
}

class _AnomalyListPageState extends ConsumerState<AnomalyListPage> {
  var _query = '';
  AnomalyStatus? _statusFilter;
  var _urgentOnly = false;

  @override
  Widget build(BuildContext context) {
    final anomalies = ref.watch(activeAnomaliesProvider);
    final strings = AppStrings.of(context);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.text('anomalies'),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                SearchBar(
                  hintText: strings.text('searchAnomaly'),
                  leading: const Icon(Icons.search),
                  onChanged: (value) {
                    setState(() => _query = value.trim().toLowerCase());
                  },
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        label: Text(strings.text('all')),
                        selected: _statusFilter == null,
                        onSelected: (_) {
                          setState(() => _statusFilter = null);
                        },
                      ),
                      const SizedBox(width: 8),
                      for (final status in AnomalyStatus.values)
                        if (status != AnomalyStatus.archived) ...[
                          ChoiceChip(
                            label: Text(strings.text('status_${status.name}')),
                            selected: _statusFilter == status,
                            onSelected: (_) {
                              setState(() => _statusFilter = status);
                            },
                          ),
                          const SizedBox(width: 8),
                        ],
                      FilterChip(
                        avatar: const Icon(Icons.priority_high, size: 18),
                        label: Text(strings.text('urgent')),
                        selected: _urgentOnly,
                        onSelected: (value) {
                          setState(() => _urgentOnly = value);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        anomalies.when(
          loading: () => const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (error, stackTrace) => const SliverFillRemaining(
            child: Center(child: Text('Impossible de charger les anomalies.')),
          ),
          data: (items) {
            final filtered = items
                .where(_matchesFilters)
                .toList(growable: false);
            if (filtered.isEmpty) {
              return const SliverFillRemaining(
                hasScrollBody: false,
                child: AnomalyEmptyState(),
              );
            }
            return SliverPadding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 96),
              sliver: SliverList.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  return AnomalyCard(anomaly: filtered[index]);
                },
              ),
            );
          },
        ),
      ],
    );
  }

  bool _matchesFilters(Anomaly anomaly) {
    if (_statusFilter != null && anomaly.status != _statusFilter) {
      return false;
    }
    if (_urgentOnly &&
        anomaly.criticality != Criticality.high &&
        anomaly.criticality != Criticality.critical) {
      return false;
    }
    return _query.isEmpty ||
        anomaly.reference.toLowerCase().contains(_query) ||
        anomaly.title.toLowerCase().contains(_query) ||
        anomaly.displaySite.toLowerCase().contains(_query) ||
        anomaly.category.toLowerCase().contains(_query) ||
        (anomaly.creatorDisplayName?.toLowerCase().contains(_query) ?? false) ||
        (anomaly.creatorLoginId?.toLowerCase().contains(_query) ?? false);
  }
}

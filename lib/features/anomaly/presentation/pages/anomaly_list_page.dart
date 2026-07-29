import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/anomaly_provider.dart';

class AnomalyListPage extends ConsumerWidget {
  const AnomalyListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final anomalies = ref.watch(anomalyListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Anomalies")),
      body: anomalies.when(
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (_, i) {
            final a = items[i];
            return ListTile(
              title: Text(a.reference),
              subtitle: Text(a.site),
              trailing: Text(a.status),
            );
          },
        ),
        loading: () =>
            const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text(e.toString())),
      ),
    );
  }
}
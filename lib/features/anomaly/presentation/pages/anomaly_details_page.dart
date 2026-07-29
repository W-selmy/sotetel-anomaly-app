import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_strings.dart';
import '../../../../shared/enums/anomaly_status.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/repositories/local_anomaly_repository.dart';
import '../../domain/entities/anomaly.dart';
import '../../domain/services/anomaly_workflow.dart';
import 'edit_anomaly_page.dart';
import '../providers/anomaly_provider.dart';
import '../widgets/anomaly_status_chip.dart';

class AnomalyDetailsPage extends ConsumerWidget {
  const AnomalyDetailsPage({required this.anomalyId, super.key});

  final String anomalyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final anomaly = ref.watch(anomalyDetailsProvider(anomalyId));

    return Scaffold(
      appBar: AppBar(title: const Text('Détail de l’anomalie')),
      body: anomaly.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            const Center(child: Text('Impossible de charger cette anomalie.')),
        data: (item) {
          if (item == null) {
            return const Center(child: Text('Anomalie introuvable.'));
          }
          return _DetailsBody(anomaly: item);
        },
      ),
    );
  }
}

class _DetailsBody extends ConsumerWidget {
  const _DetailsBody({required this.anomaly});

  final Anomaly anomaly;

  Future<void> _runAction(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    try {
      await action();
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Anomalie mise à jour.')));
      }
    } on AnomalyRepositoryException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message)));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref
        .watch(authControllerProvider)
        .valueOrNull
        ?.currentUser;
    const workflow = AnomalyWorkflow();
    final nextStatus = workflow.nextStatus(anomaly.status);
    final canEdit =
        currentUser != null &&
        (currentUser.isAdmin || currentUser.id == anomaly.createdByUserId);
    final canArchive = currentUser?.isAdmin ?? false;
    final events = ref.watch(anomalyEventsProvider(anomaly.id));

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        anomaly.reference,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    AnomalyStatusChip(status: anomaly.status),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  anomaly.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 12),
                _InfoRow(
                  icon: Icons.location_on_outlined,
                  label: anomaly.displaySite,
                ),
                _InfoRow(
                  icon: Icons.person_outline,
                  label:
                      'Créée par ${anomaly.creatorDisplayName ?? 'Compte utilisateur'} '
                      '— ID : ${anomaly.creatorLoginId ?? anomaly.createdByUserId}',
                ),
                _InfoRow(
                  icon: Icons.category_outlined,
                  label: anomaly.category,
                ),
                _InfoRow(
                  icon: Icons.priority_high,
                  label:
                      'Criticité '
                      '${AppStrings.of(context).text('criticality_${anomaly.criticality.name}')}',
                ),
                if (anomaly.equipmentType != null)
                  _InfoRow(
                    icon: Icons.router_outlined,
                    label: anomaly.equipmentType!,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _SectionCard(
          title: 'Description',
          icon: Icons.notes_outlined,
          child: Text(anomaly.description),
        ),
        const SizedBox(height: 12),
        _SectionCard(
          title: 'Recommandation',
          icon: Icons.lightbulb_outline,
          child: Text(
            anomaly.recommendation ??
                'Aucune recommandation prédéfinie trouvée. '
                    'Effectuer un diagnostic manuel.',
          ),
        ),
        if (anomaly.latitude != null && anomaly.longitude != null) ...[
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Localisation',
            icon: Icons.my_location,
            child: Text(
              '${anomaly.latitude!.toStringAsFixed(6)}, '
              '${anomaly.longitude!.toStringAsFixed(6)}'
              '${anomaly.locationAccuracy == null ? '' : ' '
                        '(±${anomaly.locationAccuracy!.round()} m)'}',
            ),
          ),
        ],
        if (anomaly.photos.isNotEmpty) ...[
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Photos (${anomaly.photos.length})',
            icon: Icons.photo_library_outlined,
            child: _PhotoGallery(photos: anomaly.photos),
          ),
        ],
        const SizedBox(height: 12),
        _SectionCard(
          title: 'Historique',
          icon: Icons.timeline,
          child: events.when(
            loading: () => const LinearProgressIndicator(),
            error: (error, stackTrace) =>
                const Text('Historique indisponible.'),
            data: (items) => Column(
              children: [for (final event in items) _EventTile(event: event)],
            ),
          ),
        ),
        const SizedBox(height: 20),
        if (canEdit && anomaly.isEditable) ...[
          OutlinedButton.icon(
            onPressed: () async {
              await Navigator.of(context).push<bool>(
                MaterialPageRoute<bool>(
                  builder: (_) => EditAnomalyPage(anomaly: anomaly),
                ),
              );
            },
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Modifier les informations'),
          ),
          const SizedBox(height: 8),
        ],
        if (canEdit && nextStatus != null)
          FilledButton.icon(
            onPressed: () => _runAction(
              context,
              () => ref
                  .read(anomalyActionsProvider)
                  .changeStatus(anomaly.id, nextStatus),
            ),
            icon: const Icon(Icons.arrow_forward),
            label: Text('Passer à « ${nextStatus.label} »'),
          ),
        if (canArchive &&
            (anomaly.status == AnomalyStatus.resolved ||
                anomaly.status == AnomalyStatus.closed)) ...[
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _runAction(
              context,
              () => ref.read(anomalyActionsProvider).archive(anomaly.id),
            ),
            icon: const Icon(Icons.archive_outlined),
            label: const Text('Archiver'),
          ),
        ],
      ],
    );
  }
}

class _PhotoGallery extends ConsumerWidget {
  const _PhotoGallery({required this.photos});

  final List<AnomalyPhoto> photos;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storage = ref.watch(photoStorageProvider);
    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: photos.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final photo = photos[index];
          return FutureBuilder<String>(
            future: storage.absolutePath(photo.relativePath),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const SizedBox(
                  width: 132,
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              return ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.file(
                  File(snapshot.data!),
                  width: 132,
                  height: 132,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 132,
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    child: const Icon(Icons.broken_image_outlined),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(label)),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Text(title, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.event});

  final AnomalyEvent event;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(
        radius: 16,
        child: Icon(Icons.check, size: 16),
      ),
      title: Text(event.summary),
      subtitle: Text('${event.createdAtUtc.toLocal()}'.split('.').first),
    );
  }
}

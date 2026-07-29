import 'package:flutter/material.dart';

import '../../../../app/localization/app_strings.dart';
import '../../../../app/theme/app_colors.dart';
import '../../domain/entities/anomaly.dart';
import '../pages/anomaly_details_page.dart';
import 'anomaly_status_chip.dart';

class AnomalyCard extends StatelessWidget {
  const AnomalyCard({required this.anomaly, super.key});

  final Anomaly anomaly;

  @override
  Widget build(BuildContext context) {
    final criticalityColor = switch (anomaly.criticality.name) {
      'critical' => AppColors.error,
      'high' => const Color(0xFFEA580C),
      'medium' => AppColors.warning,
      _ => AppColors.success,
    };

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => AnomalyDetailsPage(anomalyId: anomaly.id),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 4,
                height: 102,
                decoration: BoxDecoration(
                  color: criticalityColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            anomaly.reference,
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ),
                        AnomalyStatusChip(status: anomaly.status),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      anomaly.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.person_outline, size: 16),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '${anomaly.creatorDisplayName ?? 'Compte utilisateur'}'
                            ' • ID : ${anomaly.creatorLoginId ?? anomaly.createdByUserId}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 16),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            anomaly.displaySite,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          AppStrings.of(
                            context,
                          ).text('criticality_${anomaly.criticality.name}'),
                          style: TextStyle(
                            color: criticalityColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

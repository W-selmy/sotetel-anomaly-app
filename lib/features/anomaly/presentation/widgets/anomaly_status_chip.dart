import 'package:flutter/material.dart';

import '../../../../app/localization/app_strings.dart';
import '../../../../shared/enums/anomaly_status.dart';

class AnomalyStatusChip extends StatelessWidget {
  const AnomalyStatusChip({required this.status, super.key});

  final AnomalyStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = switch (status) {
      AnomalyStatus.newAnomaly => (
        foreground: const Color(0xFF175CD3),
        background: const Color(0xFFEFF8FF),
      ),
      AnomalyStatus.inProgress => (
        foreground: const Color(0xFFB54708),
        background: const Color(0xFFFFFAEB),
      ),
      AnomalyStatus.resolved => (
        foreground: const Color(0xFF027A48),
        background: const Color(0xFFECFDF3),
      ),
      AnomalyStatus.closed || AnomalyStatus.archived => (
        foreground: const Color(0xFF475467),
        background: const Color(0xFFF2F4F7),
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        AppStrings.of(context).text('status_${status.name}'),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: colors.foreground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

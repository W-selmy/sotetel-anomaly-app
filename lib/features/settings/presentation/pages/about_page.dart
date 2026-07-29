import 'package:flutter/material.dart';

import '../../../../app/config/app_config.dart';
import '../../../../app/localization/app_strings.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final content = _AboutContent.forLanguage(language);

    return Scaffold(
      appBar: AppBar(title: Text(strings.text('about'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
        children: [
          Center(
            child: Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Icon(
                Icons.troubleshoot_rounded,
                size: 48,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            AppConfig.appName,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            '${content.versionLabel} ${AppConfig.version}+${AppConfig.buildNumber}',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          _AboutCard(
            icon: Icons.flag_outlined,
            title: content.purposeTitle,
            body: content.purposeBody,
          ),
          _AboutCard(
            icon: Icons.offline_bolt_outlined,
            title: content.offlineTitle,
            body: content.offlineBody,
          ),
          _AboutCard(
            icon: Icons.security_outlined,
            title: content.securityTitle,
            body: content.securityBody,
          ),
          _AboutCard(
            icon: Icons.code,
            title: content.technologyTitle,
            body: 'Flutter • Dart • Riverpod • Drift/SQLite • Material 3',
          ),
          _AboutCard(
            icon: Icons.person_outline,
            title: content.authorTitle,
            body: AppConfig.author,
          ),
          const SizedBox(height: 12),
          Text(
            content.stageNotice,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  const _AboutCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(body),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutContent {
  const _AboutContent({
    required this.versionLabel,
    required this.purposeTitle,
    required this.purposeBody,
    required this.offlineTitle,
    required this.offlineBody,
    required this.securityTitle,
    required this.securityBody,
    required this.technologyTitle,
    required this.authorTitle,
    required this.stageNotice,
  });

  final String versionLabel;
  final String purposeTitle;
  final String purposeBody;
  final String offlineTitle;
  final String offlineBody;
  final String securityTitle;
  final String securityBody;
  final String technologyTitle;
  final String authorTitle;
  final String stageNotice;

  static _AboutContent forLanguage(String code) {
    return switch (code) {
      'en' => const _AboutContent(
        versionLabel: 'Version',
        purposeTitle: 'Purpose',
        purposeBody:
            'Manage field anomalies, recommendations, status history, '
            'photos and operational statistics.',
        offlineTitle: 'Local and offline',
        offlineBody:
            'All accounts and anomaly data remain on this Android device. '
            'No server or cloud synchronization is used.',
        securityTitle: 'Security',
        securityBody:
            'Passwords and recovery codes are protected with Argon2id. '
            'Administrative actions are restricted by role.',
        technologyTitle: 'Technology',
        authorTitle: 'Created by',
        stageNotice: 'Internship project — not an official commercial product.',
      ),
      'ar' => const _AboutContent(
        versionLabel: 'الإصدار',
        purposeTitle: 'هدف التطبيق',
        purposeBody:
            'إدارة أعطال الميدان والتوصيات وسجل الحالات والصور '
            'والإحصائيات التشغيلية.',
        offlineTitle: 'محلي وبدون إنترنت',
        offlineBody:
            'تبقى الحسابات وبيانات الأعطال على جهاز Android هذا. '
            'لا توجد مزامنة مع خادم أو سحابة.',
        securityTitle: 'الأمان',
        securityBody:
            'تتم حماية كلمات المرور ورموز الاسترجاع باستخدام Argon2id، '
            'وتقتصر العمليات الإدارية على الحسابات المخولة.',
        technologyTitle: 'التقنيات',
        authorTitle: 'إعداد',
        stageNotice: 'مشروع تدريب — ليس منتجاً تجارياً رسمياً.',
      ),
      _ => const _AboutContent(
        versionLabel: 'Version',
        purposeTitle: 'Objectif',
        purposeBody:
            'Gérer les anomalies terrain, les recommandations, '
            'l’historique des statuts, les photos et les statistiques.',
        offlineTitle: 'Local et hors ligne',
        offlineBody:
            'Tous les comptes et toutes les anomalies restent sur cet '
            'appareil Android. Aucun serveur ou cloud n’est utilisé.',
        securityTitle: 'Sécurité',
        securityBody:
            'Les mots de passe et codes de récupération sont protégés par '
            'Argon2id. Les actions sensibles dépendent du rôle.',
        technologyTitle: 'Technologies',
        authorTitle: 'Réalisé par',
        stageNotice:
            'Projet de stage — il ne s’agit pas d’un produit commercial '
            'officiel.',
      ),
    };
  }
}

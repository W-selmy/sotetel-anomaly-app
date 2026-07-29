import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../database/app_database.dart';

class BackupException implements Exception {
  const BackupException(this.message);

  final String message;

  @override
  String toString() => message;
}

class BackupSummary {
  const BackupSummary({
    required this.exportedAtUtc,
    required this.userCount,
    required this.anomalyCount,
    required this.photoCount,
  });

  final DateTime exportedAtUtc;
  final int userCount;
  final int anomalyCount;
  final int photoCount;
}

class BackupService {
  BackupService(this._database);

  static const _formatVersion = 1;
  static const _manifestName = 'smart_anomaly_backup.json';

  final AppDatabase _database;

  Future<BackupSummary> exportAndShare() async {
    final users = await _database.select(_database.users).get();
    final anomalies = await _database.select(_database.anomalies).get();
    final photos = await _database.select(_database.anomalyPhotos).get();
    final events = await _database.select(_database.anomalyEvents).get();
    final exportedAt = DateTime.now().toUtc();
    final manifest = <String, Object?>{
      'formatVersion': _formatVersion,
      'databaseSchemaVersion': _database.schemaVersion,
      'exportedAtUtc': exportedAt.toIso8601String(),
      'users': users.map((item) => item.toJson()).toList(growable: false),
      'anomalies': anomalies
          .map((item) => item.toJson())
          .toList(growable: false),
      'photos': photos.map((item) => item.toJson()).toList(growable: false),
      'events': events.map((item) => item.toJson()).toList(growable: false),
    };

    final archive = Archive()
      ..addFile(
        ArchiveFile.string(
          _manifestName,
          const JsonEncoder.withIndent('  ').convert(manifest),
        ),
      )
      ..addFile(
        ArchiveFile.string(
          'LISEZ-MOI.txt',
          'Sauvegarde Smart Anomaly Manager\n'
              'Date : ${DateFormat('dd/MM/yyyy HH:mm').format(exportedAt.toLocal())}\n'
              'Comptes : ${users.length}\n'
              'Anomalies : ${anomalies.length}\n'
              'Photos : ${photos.length}\n\n'
              'Ce fichier ZIP peut être ouvert par le gestionnaire de fichiers '
              'Android. Il contient une copie exploitable des données locales '
              'et des photos de l’application.\n',
        ),
      );
    final documents = await getApplicationDocumentsDirectory();
    for (final photo in photos) {
      final file = File(path.join(documents.path, photo.relativePath));
      if (await file.exists()) {
        final bytes = await file.readAsBytes();
        archive.addFile(
          ArchiveFile(
            photo.relativePath.replaceAll(r'\', '/'),
            bytes.length,
            bytes,
          ),
        );
      }
    }

    final outputDirectory = await getTemporaryDirectory();
    final stamp = DateFormat('yyyyMMdd-HHmm').format(exportedAt.toLocal());
    final output = File(
      path.join(outputDirectory.path, 'smart-anomaly-$stamp.zip'),
    );
    await output.writeAsBytes(ZipEncoder().encode(archive), flush: true);
    await SharePlus.instance.share(
      ShareParams(
        subject: 'Sauvegarde Smart Anomaly Manager',
        text:
            'Sauvegarde locale du '
            '${DateFormat('dd/MM/yyyy HH:mm').format(exportedAt.toLocal())}',
        files: [XFile(output.path, mimeType: 'application/zip')],
      ),
    );

    return BackupSummary(
      exportedAtUtc: exportedAt,
      userCount: users.length,
      anomalyCount: anomalies.length,
      photoCount: photos.length,
    );
  }
}

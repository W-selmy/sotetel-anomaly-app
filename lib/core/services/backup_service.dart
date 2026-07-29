import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:file_selector/file_selector.dart';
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
              'Android. Pour récupérer les données dans l’application, utilisez '
              'Paramètres > Restaurer une sauvegarde et sélectionnez ce ZIP.\n'
              'Ne modifiez pas smart_anomaly_backup.json.',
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
            'Sauvegarde locale du ${DateFormat('dd/MM/yyyy HH:mm').format(exportedAt.toLocal())}',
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

  Future<BackupSummary?> pickAndRestore() async {
    final selected = await openFile(
      acceptedTypeGroups: const [
        XTypeGroup(
          label: 'Sauvegarde Smart Anomaly Manager',
          extensions: ['sambackup', 'zip'],
        ),
      ],
    );
    final selectedPath = selected?.path;
    if (selectedPath == null) return null;
    return restore(File(selectedPath));
  }

  Future<BackupSummary> restore(File backupFile) async {
    Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(await backupFile.readAsBytes());
    } on Object {
      throw const BackupException(
        'Le fichier sélectionné n’est pas une sauvegarde valide.',
      );
    }
    final manifestFile = archive.files
        .where((item) => item.name == _manifestName && item.isFile)
        .firstOrNull;
    final manifestBytes = manifestFile?.readBytes();
    if (manifestBytes == null) {
      throw const BackupException('Manifeste de sauvegarde introuvable.');
    }

    late Map<String, Object?> json;
    try {
      json = jsonDecode(utf8.decode(manifestBytes)) as Map<String, Object?>;
    } on Object {
      throw const BackupException('Manifeste de sauvegarde illisible.');
    }
    if (json['formatVersion'] != _formatVersion) {
      throw const BackupException(
        'Cette version de sauvegarde n’est pas compatible.',
      );
    }

    try {
      final users = _decodeRows(json, 'users', User.fromJson);
      final anomalies = _decodeRows(json, 'anomalies', Anomaly.fromJson);
      final photos = _decodeRows(json, 'photos', AnomalyPhoto.fromJson);
      final events = _decodeRows(json, 'events', AnomalyEvent.fromJson);

      await _restorePhotoFiles(archive, photos);
      await _database.transaction(() async {
        await _database.delete(_database.appSessions).go();
        await _database.delete(_database.anomalyEvents).go();
        await _database.delete(_database.anomalyPhotos).go();
        await _database.delete(_database.anomalies).go();
        await _database.delete(_database.users).go();

        await _database.batch((batch) {
          batch.insertAll(_database.users, users);
          batch.insertAll(_database.anomalies, anomalies);
          batch.insertAll(_database.anomalyPhotos, photos);
          batch.insertAll(_database.anomalyEvents, events);
        });
      });

      final exportedAt = DateTime.parse(json['exportedAtUtc']! as String);
      return BackupSummary(
        exportedAtUtc: exportedAt,
        userCount: users.length,
        anomalyCount: anomalies.length,
        photoCount: photos.length,
      );
    } on BackupException {
      rethrow;
    } on Object {
      throw const BackupException(
        'La sauvegarde est incomplète ou contient des données invalides.',
      );
    }
  }

  List<T> _decodeRows<T>(
    Map<String, Object?> json,
    String key,
    T Function(Map<String, dynamic>) decode,
  ) {
    final rows = json[key];
    if (rows is! List) {
      throw BackupException('Section « $key » manquante.');
    }
    return rows
        .map((row) => decode(Map<String, dynamic>.from(row! as Map)))
        .toList(growable: false);
  }

  Future<void> _restorePhotoFiles(
    Archive archive,
    List<AnomalyPhoto> photos,
  ) async {
    final documents = await getApplicationDocumentsDirectory();
    for (final photo in photos) {
      final relative = path.normalize(photo.relativePath);
      if (path.isAbsolute(relative) ||
          relative.startsWith('..') ||
          !relative.startsWith('photos${path.separator}')) {
        throw const BackupException(
          'Un chemin de photo non sécurisé a été détecté.',
        );
      }
      final archivedName = photo.relativePath.replaceAll(r'\', '/');
      final entry = archive.files
          .where(
            (item) =>
                item.isFile && item.name.replaceAll(r'\', '/') == archivedName,
          )
          .firstOrNull;
      final bytes = entry?.readBytes();
      if (bytes == null) {
        throw BackupException('Photo manquante : ${photo.relativePath}');
      }
      final destination = File(path.join(documents.path, relative));
      await destination.parent.create(recursive: true);
      await destination.writeAsBytes(bytes, flush: true);
    }
  }
}

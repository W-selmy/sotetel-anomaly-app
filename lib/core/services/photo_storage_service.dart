import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../features/anomaly/domain/entities/anomaly.dart';

class PhotoStorageService {
  PhotoStorageService({Future<Directory> Function()? rootDirectory, Uuid? uuid})
    : _rootDirectory = rootDirectory ?? getApplicationDocumentsDirectory,
      _uuid = uuid ?? const Uuid();

  final Future<Directory> Function() _rootDirectory;
  final Uuid _uuid;

  Future<List<AnomalyPhoto>> storePhotos({
    required String anomalyId,
    required List<String> sourcePaths,
  }) async {
    if (sourcePaths.length > 4) {
      throw const FileSystemException(
        'Une anomalie ne peut contenir que quatre photos.',
      );
    }

    final root = await _rootDirectory();
    final photoDirectory = Directory(path.join(root.path, 'photos', anomalyId));
    await photoDirectory.create(recursive: true);

    final stored = <AnomalyPhoto>[];
    try {
      for (var index = 0; index < sourcePaths.length; index++) {
        final source = File(sourcePaths[index]);
        final extension = path.extension(source.path).toLowerCase();
        final fileName =
            '${_uuid.v4()}${extension.isEmpty ? '.jpg' : extension}';
        final relativePath = path.join('photos', anomalyId, fileName);
        final destination = await source.copy(
          path.join(root.path, relativePath),
        );
        stored.add(
          AnomalyPhoto(
            id: _uuid.v4(),
            anomalyId: anomalyId,
            relativePath: relativePath,
            capturedAtUtc: DateTime.now().toUtc(),
            sortOrder: index,
            sizeBytes: await destination.length(),
          ),
        );
      }
      return stored;
    } on Object {
      await deleteAnomalyPhotos(anomalyId);
      rethrow;
    }
  }

  Future<String> absolutePath(String relativePath) async {
    final root = await _rootDirectory();
    return path.join(root.path, relativePath);
  }

  Future<void> deleteAnomalyPhotos(String anomalyId) async {
    final root = await _rootDirectory();
    final directory = Directory(path.join(root.path, 'photos', anomalyId));
    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
  }
}

import 'dart:io';
import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:musifyy/core/errors/app_failure.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';

class FileStorageService {
  FileStorageService(this._dio);
  final Dio _dio;

  Future<String> downloadAudio(
    String url, {
    required String songId,
    required String suggestedName,
  }) async {
    final documents = await getApplicationDocumentsDirectory();
    final songDirectory = Directory(p.join(documents.path, 'songs', songId));
    await songDirectory.create(recursive: true);
    final uri = Uri.parse(url);
    final remoteName = uri.queryParameters['filename'] ?? suggestedName;
    final candidateExtension = p.extension(remoteName).toLowerCase();
    final extension =
        const {
          '.wav',
          '.mp3',
          '.flac',
          '.m4a',
          '.ogg',
        }.contains(candidateExtension)
        ? candidateExtension
        : '.wav';
    final safeTitle = _safeName(suggestedName);
    final finalFile = File(p.join(songDirectory.path, '$safeTitle$extension'));
    final partial = File('${finalFile.path}.part');
    try {
      await _dio.download(
        url,
        partial.path,
        options: Options(receiveTimeout: const Duration(minutes: 15)),
      );
      if (!await partial.exists() || await partial.length() == 0) {
        throw const StorageFailure('Downloaded audio file is empty.');
      }
      if (await finalFile.exists()) await finalFile.delete();
      await partial.rename(finalFile.path);
      return finalFile.path;
    } catch (error) {
      if (await partial.exists()) await partial.delete();
      if (error is AppFailure) rethrow;
      throw StorageFailure('Could not save the generated audio.', error);
    }
  }

  Future<String> importAudio(
    String sourcePath, {
    required String songId,
    required String suggestedName,
  }) async {
    final source = File(sourcePath);
    if (!await source.exists() || await source.length() == 0) {
      throw const StorageFailure('The selected audio file is unavailable.');
    }
    final extension = p.extension(source.path).toLowerCase();
    const supported = {
      '.mp3',
      '.wav',
      '.m4a',
      '.aac',
      '.flac',
      '.ogg',
      '.opus',
    };
    if (!supported.contains(extension)) {
      throw const StorageFailure(
        'Choose an MP3, WAV, M4A, AAC, FLAC, OGG, or Opus audio file.',
      );
    }
    final documents = await getApplicationDocumentsDirectory();
    final songDirectory = Directory(p.join(documents.path, 'songs', songId));
    await songDirectory.create(recursive: true);
    final finalFile = File(
      p.join(songDirectory.path, '${_safeName(suggestedName)}$extension'),
    );
    final partial = File('${finalFile.path}.part');
    try {
      await source.copy(partial.path);
      if (!await partial.exists() || await partial.length() == 0) {
        throw const StorageFailure('The imported audio file is empty.');
      }
      if (await finalFile.exists()) await finalFile.delete();
      await partial.rename(finalFile.path);
      return finalFile.path;
    } catch (error) {
      if (await partial.exists()) await partial.delete();
      if (error is AppFailure) rethrow;
      throw StorageFailure('Could not import the selected audio.', error);
    }
  }

  Future<void> deleteManagedFile(String filePath) async {
    if (filePath.isEmpty) return;
    final documents = await getApplicationDocumentsDirectory();
    final songsRoot = p.canonicalize(p.join(documents.path, 'songs'));
    final target = p.canonicalize(filePath);
    if (!p.isWithin(songsRoot, target)) {
      throw const StorageFailure(
        'Refusing to delete a file outside Musifyy storage.',
      );
    }
    final file = File(target);
    if (await file.exists()) await file.delete();
  }

  Future<void> export(
    String audioPath, {
    required String title,
    required String lyrics,
    required List<String> tags,
  }) async {
    final audio = File(audioPath);
    if (!await audio.exists()) {
      throw const StorageFailure('The saved audio file is missing.');
    }
    final temporary = await getTemporaryDirectory();
    final sidecar = File(
      p.join(
        temporary.path,
        'musifyy-${_safeName(title)}-${const Uuid().v4().substring(0, 6)}.txt',
      ),
    );
    await sidecar.writeAsString(
      '$title\n\n$lyrics\n\nTags: ${tags.join(', ')}',
    );
    await SharePlus.instance.share(
      ShareParams(
        title: 'Export $title',
        text: 'Generated with Musifyy',
        files: [
          XFile(audio.path),
          XFile(sidecar.path, mimeType: 'text/plain'),
        ],
        sharePositionOrigin: const Rect.fromLTWH(0, 0, 1, 1),
      ),
    );
  }

  Future<void> clearCache() async {
    final temporary = await getTemporaryDirectory();
    if (!await temporary.exists()) {
      return;
    }
    await for (final entity in temporary.list()) {
      try {
        if (entity is File &&
            (p.basename(entity.path).startsWith('musifyy') ||
                entity.path.endsWith('.part'))) {
          await entity.delete();
        }
      } catch (_) {
        // Cache cleanup is best effort and never touches managed song storage.
      }
    }
  }

  String _safeName(String value) {
    final safe = value
        .trim()
        .replaceAll(RegExp(r'[^a-zA-Z0-9 _-]'), '')
        .replaceAll(RegExp(r'\s+'), '-');
    return safe.isEmpty
        ? 'musifyy-track'
        : safe.substring(0, safe.length > 60 ? 60 : safe.length);
  }
}

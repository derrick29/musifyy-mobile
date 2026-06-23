import 'package:musifyy/data/local_db/app_database.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/data/services/file_storage_service.dart';
import 'package:uuid/uuid.dart';

class SongRepository {
  SongRepository(this._database, this._files);
  final AppDatabase _database;
  final FileStorageService _files;

  Stream<List<Song>> watchSongs() => _database.watchAllSongs();
  Future<Song?> getSong(String id) => _database.getSong(id);
  Future<void> save(Song song) => _database.saveSong(song);
  Future<void> setFavorite(Song song, bool value) =>
      _database.setFavorite(song.id, value);

  Future<void> rename(Song song, String title) => _database.saveSong(
    song.copyWith(title: title.trim(), updatedAt: DateTime.now()),
  );

  Future<Song> importAudio({
    required String sourcePath,
    required String originalFileName,
    required String title,
  }) async {
    final id = const Uuid().v4();
    String? managedPath;
    try {
      managedPath = await _files.importAudio(
        sourcePath,
        songId: id,
        suggestedName: title,
      );
      final now = DateTime.now();
      final song = Song(
        id: id,
        title: title.trim(),
        lyrics: '',
        audioFilePath: managedPath,
        createdAt: now,
        updatedAt: now,
        durationSeconds: 0,
        sourceType: SongSourceType.imported,
        originalFileName: originalFileName,
      );
      await _database.saveSong(song);
      return song;
    } catch (_) {
      if (managedPath != null) {
        try {
          await _files.deleteManagedFile(managedPath);
        } catch (_) {}
      }
      rethrow;
    }
  }

  Future<void> delete(Song song) async {
    await _database.deleteSong(song.id);
    try {
      await _files.deleteManagedFile(song.audioFilePath);
    } catch (_) {
      // The DB remains authoritative; orphan cleanup can remove a failed file later.
    }
  }

  Future<void> clear() async {
    final songs = await watchSongs().first;
    await _database.clearSongs();
    for (final song in songs) {
      try {
        await _files.deleteManagedFile(song.audioFilePath);
      } catch (_) {}
    }
  }
}

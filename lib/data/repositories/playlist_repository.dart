import 'package:musifyy/data/local_db/app_database.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:uuid/uuid.dart';

class PlaylistRepository {
  PlaylistRepository(this._database);
  final AppDatabase _database;

  Stream<List<Playlist>> watchPlaylists() => _database.watchPlaylists();
  Stream<List<Song>> watchSongs(String playlistId) =>
      _database.watchPlaylistSongs(playlistId);
  Future<Playlist?> get(String id) => _database.getPlaylist(id);
  Future<Set<String>> playlistIdsForSong(String songId) =>
      _database.playlistIdsForSong(songId);

  Future<Playlist> create(String name) async {
    final now = DateTime.now();
    final playlist = Playlist(
      id: const Uuid().v4(),
      name: name.trim(),
      createdAt: now,
      updatedAt: now,
    );
    await _database.savePlaylist(playlist);
    return playlist;
  }

  Future<void> rename(Playlist playlist, String name) => _database.savePlaylist(
    playlist.copyWith(name: name.trim(), updatedAt: DateTime.now()),
  );
  Future<void> delete(Playlist playlist) =>
      _database.deletePlaylist(playlist.id);
  Future<void> addSong(String playlistId, String songId) =>
      _database.addSongToPlaylist(playlistId, songId);
  Future<void> removeSong(String playlistId, String songId) =>
      _database.removeSongFromPlaylist(playlistId, songId);
}

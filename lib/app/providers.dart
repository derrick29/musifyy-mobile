import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:musifyy/data/local_db/app_database.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/data/repositories/song_repository.dart';
import 'package:musifyy/data/repositories/playlist_repository.dart';
import 'package:musifyy/data/services/comfy_ui_service.dart';
import 'package:musifyy/data/services/file_storage_service.dart';
import 'package:musifyy/data/services/lm_studio_service.dart';
import 'package:musifyy/data/services/settings_store.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio();
  dio.options.headers['Accept'] = 'application/json';
  ref.onDispose(dio.close);
  return dio;
});

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final settingsStoreProvider = Provider<SettingsStore>((ref) => SettingsStore());
final lmStudioServiceProvider = Provider<LmStudioService>(
  (ref) => LmStudioService(ref.watch(dioProvider)),
);
final comfyUiServiceProvider = Provider<ComfyUiService>(
  (ref) => ComfyUiService(ref.watch(dioProvider)),
);
final fileStorageProvider = Provider<FileStorageService>(
  (ref) => FileStorageService(ref.watch(dioProvider)),
);
final songRepositoryProvider = Provider<SongRepository>(
  (ref) => SongRepository(
    ref.watch(databaseProvider),
    ref.watch(fileStorageProvider),
  ),
);
final playlistRepositoryProvider = Provider<PlaylistRepository>(
  (ref) => PlaylistRepository(ref.watch(databaseProvider)),
);

class SettingsController extends AsyncNotifier<AppSettings> {
  @override
  Future<AppSettings> build() => ref.read(settingsStoreProvider).load();

  Future<void> saveSettings(AppSettings settings) async {
    state = AsyncData(settings);
    await ref.read(settingsStoreProvider).save(settings);
  }
}

final settingsControllerProvider =
    AsyncNotifierProvider<SettingsController, AppSettings>(
      SettingsController.new,
    );
final songsProvider = StreamProvider<List<Song>>(
  (ref) => ref.watch(songRepositoryProvider).watchSongs(),
);
final playlistsProvider = StreamProvider<List<Playlist>>(
  (ref) => ref.watch(playlistRepositoryProvider).watchPlaylists(),
);
final playlistSongsProvider = StreamProvider.family<List<Song>, String>(
  (ref, playlistId) =>
      ref.watch(playlistRepositoryProvider).watchSongs(playlistId),
);

final selectedSongIdProvider = StateProvider<String?>((ref) => null);
final currentSongDraftProvider = StateProvider<SongGenerationResult?>(
  (ref) => null,
);
final currentOriginalPromptProvider = StateProvider<String>((ref) => '');
final lyricsGenerationBusyProvider = StateProvider<bool>((ref) => false);

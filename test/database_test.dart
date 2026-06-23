import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:musifyy/data/local_db/app_database.dart';
import 'package:musifyy/data/models/models.dart';

void main() {
  late AppDatabase database;

  setUp(() => database = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => database.close());

  test('stores, favorites, and deletes a song with metadata', () async {
    final now = DateTime.utc(2026, 6, 20);
    final song = Song(
      id: 'song-1',
      title: 'Midnight Manila',
      lyrics: '[Verse]\nCity lights',
      tags: const ['rnb', 'tagalog-english'],
      tagExplanations: const {
        'rnb': 'Warm harmony and a pocket-focused groove.',
      },
      tagRecommendations: const [
        TagRecommendation(
          description: 'Warm live-soul production with a relaxed pocket.',
          tags: ['neo-soul', 'live drums', 'warm bass'],
        ),
      ],
      genre: 'Modern R&B',
      mood: 'Melancholic',
      language: 'Tagalog-English',
      vocalStyle: 'Female chorus',
      originalPrompt: 'A song about missing someone',
      musicPrompt: 'mellow R&B',
      audioFilePath: '/private/song.wav',
      createdAt: now,
      updatedAt: now,
    );

    await database.saveSong(song);
    expect((await database.getSong(song.id))?.tags, song.tags);
    expect(
      (await database.getSong(song.id))?.tagExplanations['rnb'],
      contains('Warm harmony'),
    );
    expect(
      (await database.getSong(song.id))?.tagRecommendations.single.tags,
      hasLength(3),
    );

    await database.setFavorite(song.id, true);
    expect((await database.getSong(song.id))?.isFavorite, isTrue);

    await database.deleteSong(song.id);
    expect(await database.getSong(song.id), isNull);
  });

  test('stores playlists and ordered song membership', () async {
    final now = DateTime.utc(2026, 6, 21);
    Song song(String id) => Song(
      id: id,
      title: 'Song $id',
      lyrics: 'Lyrics',
      audioFilePath: '/private/$id.mp3',
      createdAt: now,
      updatedAt: now,
    );
    final playlist = Playlist(
      id: 'playlist-1',
      name: 'Night Drive',
      createdAt: now,
      updatedAt: now,
    );

    await database.saveSong(song('one'));
    await database.saveSong(song('two'));
    await database.savePlaylist(playlist);
    await database.addSongToPlaylist(playlist.id, 'one');
    await database.addSongToPlaylist(playlist.id, 'two');

    expect(
      (await database.watchPlaylistSongs(playlist.id).first).map(
        (item) => item.id,
      ),
      ['one', 'two'],
    );
    expect(await database.playlistIdsForSong('one'), {playlist.id});

    await database.removeSongFromPlaylist(playlist.id, 'one');
    expect(
      (await database.watchPlaylistSongs(playlist.id).first).map(
        (item) => item.id,
      ),
      ['two'],
    );
  });

  test('persists imported audio source metadata and editable title', () async {
    final now = DateTime.utc(2026, 6, 21);
    final imported = Song(
      id: 'import-1',
      title: 'Original title',
      lyrics: '',
      audioFilePath: '/private/imported.m4a',
      createdAt: now,
      updatedAt: now,
      durationSeconds: 0,
      sourceType: SongSourceType.imported,
      originalFileName: 'voice memo.m4a',
    );

    await database.saveSong(imported);
    final stored = await database.getSong(imported.id);
    expect(stored?.sourceType, SongSourceType.imported);
    expect(stored?.originalFileName, 'voice memo.m4a');
    expect(stored?.lyrics, isEmpty);

    await database.saveSong(
      imported.copyWith(title: 'Edited title', updatedAt: now),
    );
    expect((await database.getSong(imported.id))?.title, 'Edited title');
  });
}

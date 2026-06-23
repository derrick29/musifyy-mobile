import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:musifyy/data/models/models.dart' as model;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class SongRecords extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get lyrics => text()();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();
  TextColumn get tagExplanationsJson =>
      text().withDefault(const Constant('{}'))();
  TextColumn get tagRecommendationsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get genre => text().withDefault(const Constant(''))();
  TextColumn get mood => text().withDefault(const Constant(''))();
  TextColumn get language => text().withDefault(const Constant(''))();
  TextColumn get vocalStyle => text().withDefault(const Constant(''))();
  TextColumn get originalPrompt => text().withDefault(const Constant(''))();
  TextColumn get musicPrompt => text().withDefault(const Constant(''))();
  TextColumn get audioFilePath => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  IntColumn get durationSeconds => integer().withDefault(const Constant(180))();
  TextColumn get generationPromptId => text().nullable()();
  TextColumn get workflowName => text().nullable()();
  TextColumn get sourceType =>
      text().withDefault(const Constant('generated'))();
  TextColumn get originalFileName => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class LyricsDraftRecords extends Table {
  TextColumn get id => text()();
  TextColumn get prompt => text().withDefault(const Constant(''))();
  TextColumn get tone => text().withDefault(const Constant('Emotional'))();
  TextColumn get title =>
      text().withDefault(const Constant('Untitled Draft'))();
  TextColumn get lyrics => text().withDefault(const Constant(''))();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class PlaylistRecords extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class PlaylistSongRecords extends Table {
  TextColumn get playlistId =>
      text().references(PlaylistRecords, #id, onDelete: KeyAction.cascade)();
  TextColumn get songId =>
      text().references(SongRecords, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {playlistId, songId};
}

@DriftDatabase(
  tables: [
    SongRecords,
    LyricsDraftRecords,
    PlaylistRecords,
    PlaylistSongRecords,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(songRecords, songRecords.tagExplanationsJson);
      }
      if (from < 3) {
        await migrator.addColumn(
          songRecords,
          songRecords.tagRecommendationsJson,
        );
      }
      if (from < 4) {
        await migrator.createTable(playlistRecords);
        await migrator.createTable(playlistSongRecords);
      }
      if (from < 5) {
        await migrator.addColumn(songRecords, songRecords.sourceType);
        await migrator.addColumn(songRecords, songRecords.originalFileName);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Stream<List<model.Song>> watchAllSongs() =>
      (select(songRecords)
            ..orderBy([(row) => OrderingTerm.desc(row.createdAt)]))
          .watch()
          .map((rows) => rows.map(_songFromRow).toList(growable: false));

  Future<model.Song?> getSong(String id) async {
    final row = await (select(
      songRecords,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
    return row == null ? null : _songFromRow(row);
  }

  Future<void> saveSong(model.Song song) =>
      into(songRecords).insertOnConflictUpdate(_songToCompanion(song));

  Future<void> setFavorite(String id, bool value) =>
      (update(songRecords)..where((table) => table.id.equals(id))).write(
        SongRecordsCompanion(isFavorite: Value(value)),
      );

  Future<void> deleteSong(String id) =>
      (delete(songRecords)..where((table) => table.id.equals(id))).go();

  Future<void> clearSongs() => delete(songRecords).go();

  Stream<List<model.Playlist>> watchPlaylists() =>
      (select(
        playlistRecords,
      )..orderBy([(row) => OrderingTerm.asc(row.name)])).watch().map(
        (rows) => rows
            .map(
              (row) => model.Playlist(
                id: row.id,
                name: row.name,
                createdAt: row.createdAt,
                updatedAt: row.updatedAt,
              ),
            )
            .toList(growable: false),
      );

  Future<model.Playlist?> getPlaylist(String id) async {
    final row = await (select(
      playlistRecords,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
    return row == null
        ? null
        : model.Playlist(
            id: row.id,
            name: row.name,
            createdAt: row.createdAt,
            updatedAt: row.updatedAt,
          );
  }

  Future<void> savePlaylist(model.Playlist playlist) =>
      into(playlistRecords).insertOnConflictUpdate(
        PlaylistRecordsCompanion.insert(
          id: playlist.id,
          name: playlist.name,
          createdAt: playlist.createdAt,
          updatedAt: playlist.updatedAt,
        ),
      );

  Future<void> deletePlaylist(String id) =>
      (delete(playlistRecords)..where((table) => table.id.equals(id))).go();

  Stream<List<model.Song>> watchPlaylistSongs(String playlistId) {
    final query =
        select(playlistSongRecords).join([
            innerJoin(
              songRecords,
              songRecords.id.equalsExp(playlistSongRecords.songId),
            ),
          ])
          ..where(playlistSongRecords.playlistId.equals(playlistId))
          ..orderBy([OrderingTerm.asc(playlistSongRecords.position)]);
    return query.watch().map(
      (rows) => rows
          .map((row) => _songFromRow(row.readTable(songRecords)))
          .toList(growable: false),
    );
  }

  Future<Set<String>> playlistIdsForSong(String songId) async {
    final rows = await (select(
      playlistSongRecords,
    )..where((table) => table.songId.equals(songId))).get();
    return rows.map((row) => row.playlistId).toSet();
  }

  Future<void> addSongToPlaylist(String playlistId, String songId) async {
    final maxPosition = playlistSongRecords.position.max();
    final positions =
        await (selectOnly(playlistSongRecords)
              ..addColumns([maxPosition])
              ..where(playlistSongRecords.playlistId.equals(playlistId)))
            .getSingle();
    final maximum = positions.read(maxPosition) ?? -1;
    await into(playlistSongRecords).insertOnConflictUpdate(
      PlaylistSongRecordsCompanion.insert(
        playlistId: playlistId,
        songId: songId,
        position: maximum + 1,
        addedAt: DateTime.now(),
      ),
    );
    await (update(playlistRecords)
          ..where((table) => table.id.equals(playlistId)))
        .write(PlaylistRecordsCompanion(updatedAt: Value(DateTime.now())));
  }

  Future<void> removeSongFromPlaylist(String playlistId, String songId) =>
      (delete(playlistSongRecords)..where(
            (table) =>
                table.playlistId.equals(playlistId) &
                table.songId.equals(songId),
          ))
          .go();

  Future<void> saveLyricsDraft({
    required String id,
    required String prompt,
    required String tone,
    required String title,
    required String lyrics,
    required List<String> tags,
  }) => into(lyricsDraftRecords).insertOnConflictUpdate(
    LyricsDraftRecordsCompanion.insert(
      id: id,
      prompt: Value(prompt),
      tone: Value(tone),
      title: Value(title),
      lyrics: Value(lyrics),
      tagsJson: Value(jsonEncode(tags)),
      updatedAt: DateTime.now(),
    ),
  );

  model.Song _songFromRow(SongRecord row) => model.Song(
    id: row.id,
    title: row.title,
    lyrics: row.lyrics,
    tags: (jsonDecode(row.tagsJson) as List<dynamic>).cast<String>(),
    tagExplanations:
        (jsonDecode(row.tagExplanationsJson) as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, value.toString()),
        ),
    tagRecommendations:
        (jsonDecode(row.tagRecommendationsJson) as List<dynamic>)
            .map(
              (item) => model.TagRecommendation.fromJson(
                item as Map<String, dynamic>,
              ),
            )
            .toList(growable: false),
    genre: row.genre,
    mood: row.mood,
    language: row.language,
    vocalStyle: row.vocalStyle,
    originalPrompt: row.originalPrompt,
    musicPrompt: row.musicPrompt,
    audioFilePath: row.audioFilePath,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    isFavorite: row.isFavorite,
    durationSeconds: row.durationSeconds,
    generationPromptId: row.generationPromptId,
    workflowName: row.workflowName,
    sourceType: model.SongSourceType.values.firstWhere(
      (value) => value.name == row.sourceType,
      orElse: () => model.SongSourceType.generated,
    ),
    originalFileName: row.originalFileName,
  );

  SongRecordsCompanion _songToCompanion(model.Song song) =>
      SongRecordsCompanion.insert(
        id: song.id,
        title: song.title,
        lyrics: song.lyrics,
        tagsJson: Value(jsonEncode(song.tags)),
        tagExplanationsJson: Value(jsonEncode(song.tagExplanations)),
        tagRecommendationsJson: Value(
          jsonEncode(
            song.tagRecommendations.map((item) => item.toJson()).toList(),
          ),
        ),
        genre: Value(song.genre),
        mood: Value(song.mood),
        language: Value(song.language),
        vocalStyle: Value(song.vocalStyle),
        originalPrompt: Value(song.originalPrompt),
        musicPrompt: Value(song.musicPrompt),
        audioFilePath: song.audioFilePath,
        createdAt: song.createdAt,
        updatedAt: song.updatedAt,
        isFavorite: Value(song.isFavorite),
        durationSeconds: Value(song.durationSeconds),
        generationPromptId: Value(song.generationPromptId),
        workflowName: Value(song.workflowName),
        sourceType: Value(song.sourceType.name),
        originalFileName: Value(song.originalFileName),
      );
}

LazyDatabase _openConnection() => LazyDatabase(() async {
  final directory = await getApplicationDocumentsDirectory();
  final file = File(p.join(directory.path, 'musifyy.sqlite'));
  return NativeDatabase.createInBackground(file);
});

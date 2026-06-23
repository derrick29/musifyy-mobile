import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/app/widgets/studio_widgets.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/features/library/presentation/playlist_dialogs.dart';
import 'package:musifyy/features/music_player/application/audio_player_provider.dart';
import 'package:path/path.dart' as p;

class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  String query = '';
  String? genre;
  String? mood;
  String? language;
  bool favoritesOnly = false;
  bool showPlaylists = false;
  bool importing = false;

  Future<void> _importAudio() async {
    final source = await _chooseImportSource();
    if (source == null || !mounted) return;
    FilePickerResult? result;
    try {
      result = switch (source) {
        _ImportSource.files => await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: const [
            'mp3',
            'wav',
            'm4a',
            'aac',
            'flac',
            'ogg',
            'opus',
          ],
        ),
        _ImportSource.musicLibrary => await FilePicker.platform.pickFiles(
          type: FileType.audio,
        ),
      };
    } catch (error) {
      if (mounted) _showMessage('Could not open the audio picker: $error');
      return;
    }
    if (result == null || !mounted) return;
    final selected = result.files.single;
    final sourcePath = selected.path;
    if (sourcePath == null) {
      _showMessage('This file could not be accessed on the device.');
      return;
    }
    final controller = TextEditingController(
      text: p.basenameWithoutExtension(selected.name),
    );
    final title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Import audio'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 120,
          decoration: const InputDecoration(labelText: 'Track title'),
          onSubmitted: (value) => Navigator.pop(context, value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Import'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (title == null || title.isEmpty || !mounted) return;
    setState(() => importing = true);
    try {
      await ref
          .read(songRepositoryProvider)
          .importAudio(
            sourcePath: sourcePath,
            originalFileName: selected.name,
            title: title,
          );
      if (mounted) _showMessage('“$title” was added to your Library.');
    } catch (error) {
      if (mounted) _showMessage(error.toString());
    } finally {
      if (mounted) setState(() => importing = false);
    }
  }

  Future<_ImportSource?> _chooseImportSource() async {
    if (!Platform.isIOS) return _ImportSource.files;
    return showModalBottomSheet<_ImportSource>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.folder_open_outlined),
                title: const Text('Files'),
                subtitle: const Text(
                  'Browse On My iPhone, iCloud Drive, and file providers',
                ),
                onTap: () => Navigator.pop(context, _ImportSource.files),
              ),
              ListTile(
                leading: const Icon(Icons.library_music_outlined),
                title: const Text('Music Library'),
                subtitle: const Text(
                  'Choose a locally available, non-DRM music track',
                ),
                onTap: () => Navigator.pop(context, _ImportSource.musicLibrary),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final songs = ref.watch(songsProvider);
    final playlists = ref.watch(playlistsProvider);
    return SafeArea(
      child: songs.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => EmptyState(
          icon: Icons.cloud_off,
          title: 'Library unavailable',
          message: error.toString(),
        ),
        data: (allSongs) {
          final playlistItems = playlists.value ?? const <Playlist>[];
          final genres =
              allSongs
                  .map((song) => song.genre)
                  .where((value) => value.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
          final moods =
              allSongs
                  .map((song) => song.mood)
                  .where((value) => value.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
          final languages =
              allSongs
                  .map((song) => song.language)
                  .where((value) => value.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
          final normalized = query.trim().toLowerCase();
          final filtered = allSongs
              .where((song) {
                final matchesQuery =
                    normalized.isEmpty ||
                    song.title.toLowerCase().contains(normalized) ||
                    song.lyrics.toLowerCase().contains(normalized) ||
                    song.tags.any(
                      (tag) => tag.toLowerCase().contains(normalized),
                    ) ||
                    song.originalPrompt.toLowerCase().contains(normalized);
                return matchesQuery &&
                    (genre == null || song.genre == genre) &&
                    (mood == null || song.mood == mood) &&
                    (language == null || song.language == language) &&
                    (!favoritesOnly || song.isFavorite);
              })
              .toList(growable: false);
          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                sliver: SliverList.list(
                  children: [
                    Text(
                      'YOUR LIBRARY',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        letterSpacing: 2,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Made by you.',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 18),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(
                          value: false,
                          icon: Icon(Icons.library_music),
                          label: Text('Tracks'),
                        ),
                        ButtonSegment(
                          value: true,
                          icon: Icon(Icons.queue_music),
                          label: Text('Playlists'),
                        ),
                      ],
                      selected: {showPlaylists},
                      onSelectionChanged: (selection) =>
                          setState(() => showPlaylists = selection.first),
                    ),
                    const SizedBox(height: 22),
                    if (showPlaylists)
                      OutlinedButton.icon(
                        onPressed: () => createPlaylistDialog(context, ref),
                        icon: const Icon(Icons.playlist_add),
                        label: const Text('Create playlist'),
                      )
                    else ...[
                      OutlinedButton.icon(
                        onPressed: importing ? null : _importAudio,
                        icon: importing
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.audio_file_outlined),
                        label: Text(
                          importing ? 'Importing audio…' : 'Import audio',
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        onChanged: (value) => setState(() => query = value),
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: 'Search songs, lyrics, or tags',
                        ),
                      ),
                      const SizedBox(height: 12),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            FilterChip(
                              label: const Text('Favorites'),
                              selected: favoritesOnly,
                              onSelected: (value) =>
                                  setState(() => favoritesOnly = value),
                            ),
                            const SizedBox(width: 8),
                            _FilterMenu(
                              label: genre ?? 'Genre',
                              values: genres,
                              onSelected: (value) =>
                                  setState(() => genre = value),
                            ),
                            const SizedBox(width: 8),
                            _FilterMenu(
                              label: mood ?? 'Mood',
                              values: moods,
                              onSelected: (value) =>
                                  setState(() => mood = value),
                            ),
                            const SizedBox(width: 8),
                            _FilterMenu(
                              label: language ?? 'Language',
                              values: languages,
                              onSelected: (value) =>
                                  setState(() => language = value),
                            ),
                            if (genre != null ||
                                mood != null ||
                                language != null)
                              TextButton(
                                onPressed: () => setState(() {
                                  genre = null;
                                  mood = null;
                                  language = null;
                                }),
                                child: const Text('Clear'),
                              ),
                          ],
                        ),
                      ),
                      if (filtered.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: () => ref
                              .read(playbackQueueProvider.notifier)
                              .playQueue(filtered, name: 'Library'),
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: const Text('Play all visible tracks'),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
              if (showPlaylists && playlists.isLoading)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (showPlaylists && playlistItems.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyState(
                    icon: Icons.queue_music,
                    title: 'No playlists yet',
                    message:
                        'Create a playlist, then add tracks from the Library.',
                  ),
                )
              else if (showPlaylists)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
                  sliver: SliverList.separated(
                    itemCount: playlistItems.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) =>
                        _PlaylistTile(playlist: playlistItems[index]),
                  ),
                )
              else if (allSongs.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyState(
                    icon: Icons.library_music_outlined,
                    title: 'Your studio is quiet',
                    message: 'Generated and imported tracks will appear here.',
                  ),
                )
              else if (filtered.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyState(
                    icon: Icons.search_off,
                    title: 'No matches',
                    message: 'Try another search or remove a filter.',
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
                  sliver: SliverList.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => _SongTile(
                      song: filtered[index],
                      queue: filtered,
                      index: index,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

enum _ImportSource { files, musicLibrary }

class _FilterMenu extends StatelessWidget {
  const _FilterMenu({
    required this.label,
    required this.values,
    required this.onSelected,
  });
  final String label;
  final List<String> values;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) => PopupMenuButton<String?>(
    onSelected: onSelected,
    itemBuilder: (context) => [
      const PopupMenuItem<String?>(value: null, child: Text('All')),
      ...values.map(
        (value) => PopupMenuItem<String?>(value: value, child: Text(value)),
      ),
    ],
    child: Chip(
      label: Text(label),
      avatar: const Icon(Icons.arrow_drop_down, size: 18),
    ),
  );
}

class _SongTile extends ConsumerWidget {
  const _SongTile({
    required this.song,
    required this.queue,
    required this.index,
  });
  final Song song;
  final List<Song> queue;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) => GlassCard(
    onTap: () {
      ref
          .read(previewQueueProvider.notifier)
          .set(
            PlaybackQueueSpec(
              songs: queue,
              initialIndex: index,
              name: 'Library',
            ),
          );
      context.push('/player/${song.id}');
    },
    child: Row(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF9D00FF), Color(0xFF001E22)],
            ),
          ),
          child: const Icon(Icons.music_note, color: Colors.white, size: 30),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                song.title,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 5),
              Text(
                song.sourceType == SongSourceType.imported
                    ? 'Imported audio'
                    : [
                        song.genre,
                        song.mood,
                      ].where((value) => value.isNotEmpty).join(' • '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 5),
              Text(
                _date(song.createdAt),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: song.isFavorite ? 'Remove favorite' : 'Favorite',
          onPressed: () => ref
              .read(songRepositoryProvider)
              .setFavorite(song, !song.isFavorite),
          icon: Icon(
            song.isFavorite ? Icons.favorite : Icons.favorite_border,
            color: song.isFavorite ? Colors.pinkAccent : null,
          ),
        ),
        PopupMenuButton<String>(
          onSelected: (value) async {
            if (value == 'rename') {
              await _rename(context, ref);
              return;
            }
            if (value == 'playlist') {
              await showPlaylistPicker(context, ref, song);
              return;
            }
            if (value != 'delete') return;
            final confirmed = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Delete song?'),
                content: const Text(
                  'This removes the library record and Musifyy’s private audio file. Exported copies are not affected.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('Cancel'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Delete'),
                  ),
                ],
              ),
            );
            if (confirmed == true) {
              await ref.read(songRepositoryProvider).delete(song);
            }
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'rename', child: Text('Edit title')),
            PopupMenuItem(value: 'playlist', child: Text('Add to playlists')),
            PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
        ),
      ],
    ),
  );

  Future<void> _rename(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController(text: song.title);
    final title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit track title'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 120,
          onSubmitted: (value) => Navigator.pop(context, value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (title != null && title.isNotEmpty) {
      await ref.read(songRepositoryProvider).rename(song, title);
      if (ref.read(activeAudioSessionProvider)?.songId == song.id) {
        ref
            .read(activeAudioSessionProvider.notifier)
            .activate(songId: song.id, title: title);
      }
    }
  }

  static String _date(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}

class _PlaylistTile extends StatelessWidget {
  const _PlaylistTile({required this.playlist});
  final Playlist playlist;

  @override
  Widget build(BuildContext context) => GlassCard(
    onTap: () => context.push('/playlist/${playlist.id}'),
    child: Row(
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [Color(0xFF9D00FF), Color(0xFFC400A2)],
            ),
          ),
          child: const Icon(Icons.queue_music, color: Colors.white),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            playlist.name,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const Icon(Icons.chevron_right),
      ],
    ),
  );
}

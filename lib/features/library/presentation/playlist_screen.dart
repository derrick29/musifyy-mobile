import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/app/widgets/studio_widgets.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/features/music_player/application/audio_player_provider.dart';

class PlaylistScreen extends ConsumerStatefulWidget {
  const PlaylistScreen({required this.playlistId, super.key});
  final String playlistId;

  @override
  ConsumerState<PlaylistScreen> createState() => _PlaylistScreenState();
}

class _PlaylistScreenState extends ConsumerState<PlaylistScreen> {
  Playlist? playlist;

  @override
  void initState() {
    super.initState();
    _loadPlaylist();
  }

  Future<void> _loadPlaylist() async {
    playlist = await ref
        .read(playlistRepositoryProvider)
        .get(widget.playlistId);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final songs = ref.watch(playlistSongsProvider(widget.playlistId));
    return StudioBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(playlist?.name ?? 'Playlist'),
          actions: [
            if (playlist != null)
              PopupMenuButton<String>(
                onSelected: (action) async {
                  if (action == 'rename') await _rename();
                  if (action == 'delete') await _delete();
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'rename',
                    child: Text('Rename playlist'),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete playlist'),
                  ),
                ],
              ),
            const StudioMenuButton(),
          ],
        ),
        body: SafeArea(
          top: false,
          child: songs.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => EmptyState(
              icon: Icons.error_outline,
              title: 'Playlist unavailable',
              message: error.toString(),
            ),
            data: (items) => items.isEmpty
                ? const EmptyState(
                    icon: Icons.queue_music,
                    title: 'This playlist is empty',
                    message: 'Add songs from the Library or a track’s menu.',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 48),
                    itemCount: items.length + 1,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return GradientButton(
                          label: 'Play playlist',
                          icon: Icons.play_arrow_rounded,
                          onPressed: () => ref
                              .read(playbackQueueProvider.notifier)
                              .playQueue(
                                items,
                                name: playlist?.name ?? 'Playlist',
                              ),
                        );
                      }
                      final song = items[index - 1];
                      return GlassCard(
                        onTap: () {
                          ref
                              .read(previewQueueProvider.notifier)
                              .set(
                                PlaybackQueueSpec(
                                  songs: items,
                                  initialIndex: index - 1,
                                  name: playlist?.name ?? 'Playlist',
                                ),
                              );
                          context.push('/player/${song.id}');
                        },
                        child: Row(
                          children: [
                            Text('$index'.padLeft(2, '0')),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    song.title,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  Text(song.genre),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Remove from playlist',
                              onPressed: () => ref
                                  .read(playlistRepositoryProvider)
                                  .removeSong(widget.playlistId, song.id),
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }

  Future<void> _rename() async {
    final current = playlist;
    if (current == null) return;
    final controller = TextEditingController(text: current.name);
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename playlist'),
        content: TextField(controller: controller, autofocus: true),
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
    if (name != null && name.isNotEmpty) {
      await ref.read(playlistRepositoryProvider).rename(current, name);
      await _loadPlaylist();
    }
  }

  Future<void> _delete() async {
    final current = playlist;
    if (current == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete playlist?'),
        content: const Text('Songs remain in your Library.'),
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
      await ref.read(playlistRepositoryProvider).delete(current);
      if (mounted) context.go('/library');
    }
  }
}

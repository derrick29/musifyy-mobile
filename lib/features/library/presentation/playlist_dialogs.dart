import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/data/models/models.dart';

Future<Playlist?> createPlaylistDialog(
  BuildContext context,
  WidgetRef ref,
) async {
  final controller = TextEditingController();
  final name = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('New playlist'),
      content: TextField(
        controller: controller,
        autofocus: true,
        maxLength: 80,
        textCapitalization: TextCapitalization.words,
        decoration: const InputDecoration(hintText: 'Playlist name'),
        onSubmitted: (value) => Navigator.pop(context, value.trim()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, controller.text.trim()),
          child: const Text('Create'),
        ),
      ],
    ),
  );
  controller.dispose();
  if (name == null || name.isEmpty) return null;
  return ref.read(playlistRepositoryProvider).create(name);
}

Future<void> showPlaylistPicker(
  BuildContext context,
  WidgetRef ref,
  Song song,
) async {
  final repository = ref.read(playlistRepositoryProvider);
  var playlists = await repository.watchPlaylists().first;
  final selected = await repository.playlistIdsForSong(song.id);
  if (!context.mounted) return;
  await showDialog<void>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setDialogState) => AlertDialog(
        title: Text('Add “${song.title}” to playlists'),
        content: SizedBox(
          width: double.maxFinite,
          child: playlists.isEmpty
              ? const Text('Create your first playlist to organize this song.')
              : ListView(
                  shrinkWrap: true,
                  children: playlists
                      .map(
                        (playlist) => CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(playlist.name),
                          value: selected.contains(playlist.id),
                          onChanged: (checked) async {
                            if (checked == true) {
                              await repository.addSong(playlist.id, song.id);
                              selected.add(playlist.id);
                            } else {
                              await repository.removeSong(playlist.id, song.id);
                              selected.remove(playlist.id);
                            }
                            setDialogState(() {});
                          },
                        ),
                      )
                      .toList(),
                ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () async {
              final playlist = await createPlaylistDialog(context, ref);
              if (playlist != null) {
                await repository.addSong(playlist.id, song.id);
                playlists = [...playlists, playlist];
                selected.add(playlist.id);
                setDialogState(() {});
              }
            },
            icon: const Icon(Icons.add),
            label: const Text('New playlist'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Done'),
          ),
        ],
      ),
    ),
  );
}

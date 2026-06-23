import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:musifyy/app/widgets/studio_widgets.dart';
import 'package:musifyy/features/create_music/presentation/create_music_screen.dart';
import 'package:musifyy/features/create_music/presentation/song_builder_screen.dart';
import 'package:musifyy/features/library/presentation/library_screen.dart';
import 'package:musifyy/features/library/presentation/playlist_screen.dart';
import 'package:musifyy/features/lyrics_studio/presentation/lyrics_studio_screen.dart';
import 'package:musifyy/features/music_generation/presentation/generation_progress_screen.dart';
import 'package:musifyy/features/music_player/presentation/music_player_screen.dart';
import 'package:musifyy/features/settings/presentation/settings_screen.dart';

final appRouter = GoRouter(
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          _NavigationFrame(shell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const CreateMusicScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/library',
              builder: (context, state) => const LibraryScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/lyrics',
              builder: (context, state) => const LyricsStudioScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/builder',
      builder: (context, state) => const SongBuilderScreen(),
    ),
    GoRoute(
      path: '/progress',
      builder: (context, state) => const GenerationProgressScreen(),
    ),
    GoRoute(
      path: '/player/:id',
      builder: (context, state) =>
          MusicPlayerScreen(songId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/playlist/:id',
      builder: (context, state) =>
          PlaylistScreen(playlistId: state.pathParameters['id']!),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: EmptyState(
      icon: Icons.route_rounded,
      title: 'Screen not found',
      message: state.error.toString(),
    ),
  ),
);

class _NavigationFrame extends StatelessWidget {
  const _NavigationFrame({required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) => StudioBackground(
    child: Scaffold(
      backgroundColor: Colors.transparent,
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (index) =>
            shell.goBranch(index, initialLocation: index == shell.currentIndex),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome),
            label: 'Create',
          ),
          NavigationDestination(
            icon: Icon(Icons.library_music_outlined),
            selectedIcon: Icon(Icons.library_music),
            label: 'Library',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note),
            label: 'Lyrics',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_outlined),
            selectedIcon: Icon(Icons.tune),
            label: 'Settings',
          ),
        ],
      ),
    ),
  );
}

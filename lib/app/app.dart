import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/app/router/app_router.dart';
import 'package:musifyy/app/theme/app_theme.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/features/music_generation/application/generation_controller.dart';

class MusifyyApp extends ConsumerWidget {
  const MusifyyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(settingsControllerProvider).value ?? const AppSettings();
    final themeMode = switch (settings.themeMode) {
      AppThemeMode.system => ThemeMode.system,
      AppThemeMode.dark => ThemeMode.dark,
      AppThemeMode.light => ThemeMode.light,
    };
    return MaterialApp.router(
      title: 'Musifyy',
      debugShowCheckedModeBanner: false,
      theme: buildMusifyyTheme(Brightness.light),
      darkTheme: buildMusifyyTheme(Brightness.dark),
      themeMode: themeMode,
      routerConfig: appRouter,
      builder: (context, child) => Stack(
        children: [
          child ?? const SizedBox.shrink(),
          const _GenerationStatusOverlay(),
        ],
      ),
    );
  }
}

class _GenerationStatusOverlay extends ConsumerWidget {
  const _GenerationStatusOverlay();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final generation = ref.watch(musicGenerationControllerProvider);
    if (!generation.statusVisible) return const SizedBox.shrink();
    final isError = generation.error != null;
    final isReady = generation.savedSong != null && !generation.isRunning;
    final label = isError
        ? 'Music generation failed'
        : isReady
        ? 'Track ready: ${generation.savedSong!.title}'
        : 'Rendering: ${generation.currentTitle ?? 'new track'}';
    return Positioned(
      top: MediaQuery.paddingOf(context).top + 58,
      left: 16,
      right: 16,
      child: Material(
        elevation: 12,
        color: Theme.of(context).colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => appRouter.go('/progress'),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
            child: Row(
              children: [
                if (generation.isRunning)
                  const SizedBox.square(
                    dimension: 22,
                    child: CircularProgressIndicator(strokeWidth: 2.5),
                  )
                else
                  Icon(
                    isError ? Icons.error_rounded : Icons.check_circle_rounded,
                    color: isError
                        ? Theme.of(context).colorScheme.error
                        : Theme.of(context).colorScheme.secondary,
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      Text(
                        'Tap to view generation status',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (generation.isRunning)
                  const Icon(Icons.chevron_right_rounded)
                else
                  IconButton(
                    tooltip: 'Dismiss status',
                    onPressed: ref
                        .read(musicGenerationControllerProvider.notifier)
                        .dismissStatus,
                    icon: const Icon(Icons.close_rounded, size: 20),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

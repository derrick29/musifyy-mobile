import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/app/widgets/studio_widgets.dart';
import 'package:musifyy/features/create_music/application/create_music_controller.dart';
import 'package:musifyy/features/create_music/application/voice_prompt_controller.dart';

class CreateMusicScreen extends ConsumerStatefulWidget {
  const CreateMusicScreen({super.key});

  @override
  ConsumerState<CreateMusicScreen> createState() => _CreateMusicScreenState();
}

class _CreateMusicScreenState extends ConsumerState<CreateMusicScreen> {
  late final TextEditingController _promptController;
  late final TextEditingController _titleController;
  late final TextEditingController _tagsController;

  @override
  void initState() {
    super.initState();
    _promptController = TextEditingController(
      text: ref.read(createMusicControllerProvider).prompt,
    );
    final state = ref.read(createMusicControllerProvider);
    _titleController = TextEditingController(text: state.title);
    _tagsController = TextEditingController(text: state.tags);
  }

  @override
  void dispose() {
    _promptController.dispose();
    _titleController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createMusicControllerProvider);
    final lyricsBusy =
        state.isGenerating || ref.watch(lyricsGenerationBusyProvider);
    final voice = ref.watch(voicePromptControllerProvider);
    final settings = ref.watch(settingsControllerProvider).value;
    ref.listen(voicePromptControllerProvider, (previous, next) {
      if (next.words.isNotEmpty && next.words != _promptController.text) {
        _promptController.text = next.words;
        _promptController.selection = TextSelection.collapsed(
          offset: next.words.length,
        );
        ref.read(createMusicControllerProvider.notifier).setPrompt(next.words);
      }
    });
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 120),
            sliver: SliverList.list(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CREATE MUSIC',
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  letterSpacing: 2,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Turn a thought\ninto a track.',
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                        ],
                      ),
                    ),
                    const Material(
                      shape: CircleBorder(),
                      color: Colors.white10,
                      child: StudioMenuButton(),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.auto_awesome,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Describe your song',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _promptController,
                        enabled: !lyricsBusy,
                        minLines: 5,
                        maxLines: 8,
                        maxLength: 2000,
                        onChanged: ref
                            .read(createMusicControllerProvider.notifier)
                            .setPrompt,
                        decoration: const InputDecoration(
                          hintText: 'Create a Rap style music about chickens…',
                          alignLabelWithHint: true,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _titleController,
                        enabled: !lyricsBusy,
                        onChanged: ref
                            .read(createMusicControllerProvider.notifier)
                            .setTitle,
                        decoration: const InputDecoration(
                          labelText: 'Song title (optional)',
                          hintText: 'Leave blank for an AI suggestion',
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _tagsController,
                        enabled: !lyricsBusy,
                        minLines: 2,
                        maxLines: 4,
                        onChanged: ref
                            .read(createMusicControllerProvider.notifier)
                            .setTags,
                        decoration: const InputDecoration(
                          labelText: 'Tags (optional)',
                          hintText:
                              'neo-soul, warm, brushed drums, female chorus',
                          helperText:
                              'Paste AI-recommended tags here, separated by commas.',
                        ),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<int>(
                        initialValue: state.durationSeconds,
                        decoration: const InputDecoration(
                          labelText: 'Track duration',
                        ),
                        items: const [60, 90, 120, 180, 240, 300]
                            .map(
                              (seconds) => DropdownMenuItem(
                                value: seconds,
                                child: Text(
                                  seconds < 60
                                      ? '$seconds seconds'
                                      : '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}',
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: lyricsBusy
                            ? null
                            : (seconds) {
                                if (seconds != null) {
                                  ref
                                      .read(
                                        createMusicControllerProvider.notifier,
                                      )
                                      .setDuration(seconds);
                                }
                              },
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed:
                                  settings?.enableVoiceInput == false ||
                                      lyricsBusy
                                  ? null
                                  : ref
                                        .read(
                                          voicePromptControllerProvider
                                              .notifier,
                                        )
                                        .toggle,
                              icon: Icon(
                                voice.isListening
                                    ? Icons.stop_circle_outlined
                                    : Icons.mic_none_rounded,
                              ),
                              label: Text(
                                voice.isListening
                                    ? 'Stop listening'
                                    : 'Speak your idea',
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (voice.error != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          voice.error!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (state.error != null) ...[
                  const SizedBox(height: 18),
                  GlassCard(
                    child: Row(
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Text(state.error!)),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 28),
                GradientButton(
                  label: 'Generate lyrics & tags',
                  icon: Icons.auto_awesome,
                  busy: lyricsBusy,
                  onPressed: state.prompt.trim().isEmpty
                      ? null
                      : () async {
                          final success = await ref
                              .read(createMusicControllerProvider.notifier)
                              .generate();
                          if (success && context.mounted) {
                            context.push('/builder');
                          }
                        },
                ),
                const SizedBox(height: 12),
                Text(
                  settings?.lmStudioUrl.isEmpty ?? true
                      ? 'Set up LM Studio in Settings before generating.'
                      : 'Lyrics are generated by your configured LM Studio server.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

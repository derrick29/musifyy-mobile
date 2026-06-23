import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/app/widgets/studio_widgets.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/features/create_music/application/create_music_controller.dart';
import 'package:musifyy/features/music_generation/application/generation_controller.dart';

class SongBuilderScreen extends ConsumerStatefulWidget {
  const SongBuilderScreen({super.key});

  @override
  ConsumerState<SongBuilderScreen> createState() => _SongBuilderScreenState();
}

class _SongBuilderScreenState extends ConsumerState<SongBuilderScreen> {
  late final TextEditingController title;
  late final TextEditingController lyrics;
  late final TextEditingController tags;
  String genre = '';
  String mood = '';
  late final TextEditingController language;
  late final TextEditingController duration;
  late final TextEditingController musicPrompt;
  String vocalStyle = '';
  Map<String, String> tagExplanations = const {};
  List<TagRecommendation> tagRecommendations = const [];

  @override
  void initState() {
    super.initState();
    final song = ref.read(currentSongDraftProvider);
    title = TextEditingController(text: song?.title ?? 'Untitled Song');
    lyrics = TextEditingController(text: song?.lyrics ?? '');
    tags = TextEditingController(text: song?.tags.join(', ') ?? '');
    tagExplanations = song?.tagExplanations ?? const {};
    tagRecommendations = song?.tagRecommendations ?? const [];
    genre = song?.genre ?? '';
    mood = song?.mood ?? '';
    language = TextEditingController(text: song?.language ?? '');
    vocalStyle = song?.vocalStyle ?? '';
    duration = TextEditingController(text: '${song?.durationSeconds ?? 180}');
    musicPrompt = TextEditingController(text: song?.musicPrompt ?? '');
  }

  SongGenerationResult get value => SongGenerationResult(
    title: title.text.trim(),
    lyrics: lyrics.text.trim(),
    tags: parseCommaSeparatedTags(tags.text),
    tagExplanations: tagExplanations,
    tagRecommendations: tagRecommendations,
    musicPrompt: musicPrompt.text.trim(),
    genre: genre,
    mood: mood,
    language: language.text.trim(),
    vocalStyle: vocalStyle,
    durationSeconds: int.tryParse(duration.text) ?? 180,
  );

  void sync(SongGenerationResult song) {
    title.text = song.title;
    lyrics.text = song.lyrics;
    tags.text = song.tags.join(', ');
    tagExplanations = song.tagExplanations;
    tagRecommendations = song.tagRecommendations;
    genre = song.genre;
    mood = song.mood;
    language.text = song.language;
    vocalStyle = song.vocalStyle;
    duration.text = '${song.durationSeconds}';
    musicPrompt.text = song.musicPrompt;
  }

  Future<void> improve(GenerationOperation operation) async {
    final success = await ref
        .read(createMusicControllerProvider.notifier)
        .generate(operation: operation, current: value);
    final next = ref.read(currentSongDraftProvider);
    if (success && next != null) sync(next);
    if (mounted) setState(() {});
  }

  Future<void> generateMoreTags() async {
    final success = await ref
        .read(createMusicControllerProvider.notifier)
        .generateMoreTags(value);
    final next = ref.read(currentSongDraftProvider);
    if (success && next != null) {
      tagExplanations = next.tagExplanations;
      tagRecommendations = next.tagRecommendations;
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    for (final controller in [
      title,
      lyrics,
      tags,
      language,
      duration,
      musicPrompt,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final creation = ref.watch(createMusicControllerProvider);
    final musicGeneration = ref.watch(musicGenerationControllerProvider);
    return StudioBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text('AI Song Builder'),
          actions: const [StudioMenuButton()],
          bottom: creation.isGenerating
              ? const PreferredSize(
                  preferredSize: Size.fromHeight(3),
                  child: LinearProgressIndicator(minHeight: 3),
                )
              : null,
        ),
        body: SafeArea(
          top: false,
          child: AbsorbPointer(
            absorbing: creation.isGenerating,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 48),
              children: [
                Text(
                  'Shape every detail',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Everything stays editable until you send it to your music workflow.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                GlassCard(
                  child: Column(
                    children: [
                      TextField(
                        controller: title,
                        decoration: const InputDecoration(
                          labelText: 'Song title',
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: lyrics,
                        minLines: 14,
                        maxLines: 30,
                        decoration: const InputDecoration(
                          labelText: 'Lyrics',
                          alignLabelWithHint: true,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: tags,
                        minLines: 2,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Tags (comma separated)',
                        ),
                      ),
                      if (tagRecommendations.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'AI TAG RECOMMENDATIONS',
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  letterSpacing: 1.2,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary,
                                ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...tagRecommendations.map(
                          (recommendation) => Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.secondary.withValues(alpha: 0.07),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Theme.of(
                                  context,
                                ).colorScheme.secondary.withValues(alpha: 0.22),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.auto_awesome, size: 18),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text.rich(
                                        TextSpan(
                                          children: [
                                            const TextSpan(
                                              text: 'Description: ',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            TextSpan(
                                              text: recommendation.description,
                                            ),
                                          ],
                                        ),
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyMedium,
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: 'Copy recommended tags',
                                      visualDensity: VisualDensity.compact,
                                      onPressed: () async {
                                        await Clipboard.setData(
                                          ClipboardData(
                                            text: recommendation.tags.join(
                                              ', ',
                                            ),
                                          ),
                                        );
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Recommended tags copied',
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      icon: const Icon(
                                        Icons.copy_rounded,
                                        size: 20,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Tags: ${recommendation.tags.join(', ')}',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                GlassCard(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: language,
                              decoration: const InputDecoration(
                                labelText: 'Language',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: duration,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Seconds',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: musicPrompt,
                        minLines: 4,
                        maxLines: 8,
                        decoration: const InputDecoration(
                          labelText: 'Music prompt',
                          alignLabelWithHint: true,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: creation.isGenerating
                          ? null
                          : () => improve(GenerationOperation.regenerateLyrics),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Regenerate lyrics'),
                    ),
                    OutlinedButton.icon(
                      onPressed: creation.isGenerating
                          ? null
                          : () => improve(GenerationOperation.improveLyrics),
                      icon: const Icon(Icons.auto_fix_high),
                      label: const Text('Improve lyrics'),
                    ),
                    OutlinedButton.icon(
                      onPressed: creation.isGenerating
                          ? null
                          : generateMoreTags,
                      icon: const Icon(Icons.sell_outlined),
                      label: const Text('Generate 10 tag recommendations'),
                    ),
                  ],
                ),
                if (creation.error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    creation.error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 26),
                GradientButton(
                  label: musicGeneration.isRunning
                      ? 'View ongoing generation'
                      : 'Generate music',
                  icon: Icons.graphic_eq,
                  onPressed: value.title.isEmpty || value.lyrics.isEmpty
                      ? null
                      : () {
                          if (musicGeneration.isRunning) {
                            context.push('/progress');
                            return;
                          }
                          ref
                              .read(musicGenerationControllerProvider.notifier)
                              .reset();
                          final result = value;
                          ref.read(currentSongDraftProvider.notifier).state =
                              result;
                          context.push('/progress');
                        },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

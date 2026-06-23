import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/app/widgets/studio_widgets.dart';
import 'package:musifyy/core/errors/app_failure.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:uuid/uuid.dart';

class LyricsStudioScreen extends ConsumerStatefulWidget {
  const LyricsStudioScreen({super.key});

  @override
  ConsumerState<LyricsStudioScreen> createState() => _LyricsStudioScreenState();
}

class _LyricsStudioScreenState extends ConsumerState<LyricsStudioScreen> {
  final prompt = TextEditingController();
  final title = TextEditingController();
  final lyrics = TextEditingController();
  final tags = TextEditingController();
  String tone = 'Emotional';
  Map<String, String> tagExplanations = const {};
  List<TagRecommendation> tagRecommendations = const [];
  bool busy = false;
  String? message;

  static const tones = [
    'Emotional',
    'Romantic',
    'Dark',
    'Funny',
    'Motivational',
    'Cinematic',
    'Poetic',
    'Storytelling',
  ];

  @override
  void dispose() {
    prompt.dispose();
    title.dispose();
    lyrics.dispose();
    tags.dispose();
    super.dispose();
  }

  Future<void> run(GenerationOperation operation) async {
    if (ref.read(lyricsGenerationBusyProvider)) {
      setState(() => message = 'Another lyrics generation is already running.');
      return;
    }
    final settings = ref.read(settingsControllerProvider).value;
    if (settings == null || settings.lmStudioUrl.isEmpty) {
      setState(() => message = 'Configure LM Studio in Settings first.');
      return;
    }
    setState(() {
      busy = true;
      message = null;
    });
    ref.read(lyricsGenerationBusyProvider.notifier).state = true;
    try {
      final result = await ref
          .read(lmStudioServiceProvider)
          .generate(
            SongGenerationRequest(
              prompt: '${prompt.text}\nTone: $tone',
              moods: [tone],
              language: settings.defaultLanguage,
              vocalStyle: '',
              durationSeconds: settings.defaultDuration,
              currentTitle: title.text,
              currentLyrics: lyrics.text,
              currentTags: tags.text
                  .split(',')
                  .map((item) => item.trim())
                  .where((item) => item.isNotEmpty)
                  .toList(),
              operation: operation,
            ),
            settings,
          );
      title.text = result.title;
      lyrics.text = result.lyrics;
      tags.text = result.tags.join(', ');
      tagExplanations = result.tagExplanations;
      tagRecommendations = result.tagRecommendations;
      setState(() => message = 'Lyrics updated');
    } catch (error) {
      setState(() => message = readableError(error));
    } finally {
      ref.read(lyricsGenerationBusyProvider.notifier).state = false;
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> saveDraft() async {
    await ref
        .read(databaseProvider)
        .saveLyricsDraft(
          id: const Uuid().v4(),
          prompt: prompt.text,
          tone: tone,
          title: title.text.isEmpty ? 'Untitled Draft' : title.text,
          lyrics: lyrics.text,
          tags: tags.text
              .split(',')
              .map((item) => item.trim())
              .where((item) => item.isNotEmpty)
              .toList(),
        );
    if (mounted) setState(() => message = 'Draft saved on this device');
  }

  void buildSong() {
    final settings =
        ref.read(settingsControllerProvider).value ?? const AppSettings();
    final result = SongGenerationResult(
      title: title.text.isEmpty ? 'Untitled Song' : title.text,
      lyrics: lyrics.text,
      tags: tags.text
          .split(',')
          .map((item) => item.trim())
          .where((item) => item.isNotEmpty)
          .toList(),
      tagExplanations: tagExplanations,
      tagRecommendations: tagRecommendations,
      musicPrompt: '${settings.defaultGenre}, $tone',
      genre: settings.defaultGenre,
      mood: tone,
      language: settings.defaultLanguage,
      vocalStyle: '',
      durationSeconds: settings.defaultDuration,
    );
    ref.read(currentSongDraftProvider.notifier).state = result;
    ref.read(currentOriginalPromptProvider.notifier).state = prompt.text;
    context.push('/builder');
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: AbsorbPointer(
      absorbing: busy,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 120),
        children: [
          Text(
            'LYRICS STUDIO',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              letterSpacing: 2,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Write what the\nmusic should say.',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 24),
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: prompt,
                  minLines: 3,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    labelText: 'What is this song about?',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 18),
                Text('TONE', style: Theme.of(context).textTheme.labelMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: tones
                      .map(
                        (value) => ChoiceChip(
                          label: Text(value),
                          selected: tone == value,
                          onSelected: (_) => setState(() => tone = value),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 18),
                GradientButton(
                  label: 'Generate lyrics',
                  busy: busy,
                  onPressed: prompt.text.trim().isEmpty
                      ? null
                      : () => run(GenerationOperation.generate),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GlassCard(
            child: Column(
              children: [
                TextField(
                  controller: title,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: lyrics,
                  minLines: 14,
                  maxLines: 32,
                  decoration: const InputDecoration(
                    labelText: 'Lyrics editor',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: tags,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Tags'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: busy || lyrics.text.isEmpty
                    ? null
                    : () => run(GenerationOperation.improveLyrics),
                icon: const Icon(Icons.auto_fix_high),
                label: const Text('Improve lyrics'),
              ),
              OutlinedButton.icon(
                onPressed: busy || lyrics.text.isEmpty
                    ? null
                    : () => run(GenerationOperation.improveTags),
                icon: const Icon(Icons.sell_outlined),
                label: const Text('Generate tags'),
              ),
              OutlinedButton.icon(
                onPressed: lyrics.text.isEmpty ? null : saveDraft,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Save draft'),
              ),
            ],
          ),
          if (message != null) ...[
            const SizedBox(height: 12),
            Text(message!, textAlign: TextAlign.center),
          ],
          const SizedBox(height: 22),
          GradientButton(
            label: 'Generate music from lyrics',
            icon: Icons.graphic_eq,
            onPressed: lyrics.text.trim().isEmpty ? null : buildSong,
          ),
        ],
      ),
    ),
  );
}

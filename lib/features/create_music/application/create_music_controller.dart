import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/core/errors/app_failure.dart';
import 'package:musifyy/data/models/models.dart';

class CreateMusicState {
  const CreateMusicState({
    this.prompt = '',
    this.title = '',
    this.tags = '',
    this.durationSeconds = 180,
    this.isGenerating = false,
    this.error,
  });

  final String prompt;
  final String title;
  final String tags;
  final int durationSeconds;
  final bool isGenerating;
  final String? error;

  CreateMusicState copyWith({
    String? prompt,
    String? title,
    String? tags,
    int? durationSeconds,
    bool? isGenerating,
    String? error,
    bool clearError = false,
  }) => CreateMusicState(
    prompt: prompt ?? this.prompt,
    title: title ?? this.title,
    tags: tags ?? this.tags,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    isGenerating: isGenerating ?? this.isGenerating,
    error: clearError ? null : error ?? this.error,
  );
}

class CreateMusicController extends Notifier<CreateMusicState> {
  @override
  CreateMusicState build() => const CreateMusicState();

  void setPrompt(String value) =>
      state = state.copyWith(prompt: value, clearError: true);

  void setTitle(String value) => state = state.copyWith(title: value);

  void setTags(String value) => state = state.copyWith(tags: value);

  void setDuration(int value) =>
      state = state.copyWith(durationSeconds: value.clamp(30, 600));

  Future<bool> generate({
    GenerationOperation operation = GenerationOperation.generate,
    SongGenerationResult? current,
  }) async {
    if (state.isGenerating || ref.read(lyricsGenerationBusyProvider)) {
      state = state.copyWith(
        error: 'Another lyrics generation is already running.',
      );
      return false;
    }
    final settings = ref.read(settingsControllerProvider).value;
    if (settings == null) return false;
    if (settings.lmStudioUrl.trim().isEmpty) {
      state = state.copyWith(
        error: 'Configure the LM Studio URL in Settings first.',
      );
      return false;
    }
    state = state.copyWith(isGenerating: true, clearError: true);
    ref.read(lyricsGenerationBusyProvider.notifier).state = true;
    try {
      final request = SongGenerationRequest(
        prompt: state.prompt,
        language: settings.defaultLanguage,
        vocalStyle: '',
        durationSeconds: current?.durationSeconds ?? state.durationSeconds,
        currentTitle:
            current?.title ??
            (state.title.trim().isEmpty ? null : state.title.trim()),
        currentLyrics: current?.lyrics,
        currentTags: parseCommaSeparatedTags(
          current == null ? state.tags : current.tags.join(','),
        ),
        operation: operation,
      );
      final result = await ref
          .read(lmStudioServiceProvider)
          .generate(request, settings);
      ref.read(currentSongDraftProvider.notifier).state = result;
      ref.read(currentOriginalPromptProvider.notifier).state = state.prompt;
      state = state.copyWith(isGenerating: false);
      return true;
    } catch (error) {
      state = state.copyWith(isGenerating: false, error: readableError(error));
      return false;
    } finally {
      ref.read(lyricsGenerationBusyProvider.notifier).state = false;
    }
  }

  Future<bool> generateMoreTags(SongGenerationResult current) async {
    if (state.isGenerating || ref.read(lyricsGenerationBusyProvider)) {
      state = state.copyWith(
        error: 'Another lyrics generation is already running.',
      );
      return false;
    }
    final settings = ref.read(settingsControllerProvider).value;
    if (settings == null) return false;
    if (settings.lmStudioUrl.trim().isEmpty) {
      state = state.copyWith(
        error: 'Configure the LM Studio URL in Settings first.',
      );
      return false;
    }
    state = state.copyWith(isGenerating: true, clearError: true);
    ref.read(lyricsGenerationBusyProvider.notifier).state = true;
    try {
      final recommendations = await ref
          .read(lmStudioServiceProvider)
          .generateMoreTags(
            song: current,
            originalPrompt: ref.read(currentOriginalPromptProvider),
            settings: settings,
          );
      ref.read(currentSongDraftProvider.notifier).state =
          appendTagRecommendations(current, recommendations);
      state = state.copyWith(isGenerating: false);
      return true;
    } catch (error) {
      state = state.copyWith(isGenerating: false, error: readableError(error));
      return false;
    } finally {
      ref.read(lyricsGenerationBusyProvider.notifier).state = false;
    }
  }
}

List<String> parseCommaSeparatedTags(String value) => <String>{
  ...value.split(',').map((tag) => tag.trim()).where((tag) => tag.isNotEmpty),
}.toList();

SongGenerationResult appendTagRecommendation(
  SongGenerationResult song,
  TagRecommendation recommendation,
) => appendTagRecommendations(song, [recommendation]);

SongGenerationResult appendTagRecommendations(
  SongGenerationResult song,
  List<TagRecommendation> recommendations,
) => song.copyWith(
  tagRecommendations: [...song.tagRecommendations, ...recommendations],
  tagExplanations: {
    ...song.tagExplanations,
    for (final recommendation in recommendations)
      for (final tag in recommendation.tags) tag: recommendation.description,
  },
);

final createMusicControllerProvider =
    NotifierProvider<CreateMusicController, CreateMusicState>(
      CreateMusicController.new,
    );

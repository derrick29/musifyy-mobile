import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/core/errors/app_failure.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:uuid/uuid.dart';

class MusicGenerationState {
  MusicGenerationState({
    this.isRunning = false,
    this.error,
    this.savedSong,
    this.currentTitle,
    this.statusVisible = false,
    List<GenerationStep>? steps,
  }) : steps =
           steps ??
           GenerationStepKind.values
               .map((kind) => GenerationStep(kind: kind))
               .toList(growable: false);

  final bool isRunning;
  final String? error;
  final Song? savedSong;
  final String? currentTitle;
  final bool statusVisible;
  final List<GenerationStep> steps;

  MusicGenerationState copyWith({
    bool? isRunning,
    String? error,
    bool clearError = false,
    Song? savedSong,
    String? currentTitle,
    bool? statusVisible,
    List<GenerationStep>? steps,
  }) => MusicGenerationState(
    isRunning: isRunning ?? this.isRunning,
    error: clearError ? null : error ?? this.error,
    savedSong: savedSong ?? this.savedSong,
    currentTitle: currentTitle ?? this.currentTitle,
    statusVisible: statusVisible ?? this.statusVisible,
    steps: steps ?? this.steps,
  );
}

class MusicGenerationController extends Notifier<MusicGenerationState> {
  @override
  MusicGenerationState build() => MusicGenerationState();

  void reset() => state = MusicGenerationState();

  void dismissStatus() => state = state.copyWith(statusVisible: false);

  void _setStep(
    GenerationStepKind kind,
    GenerationStepStatus status, [
    String? message,
  ]) {
    state = state.copyWith(
      steps: state.steps
          .map(
            (step) => step.kind == kind
                ? step.copyWith(status: status, message: message)
                : step,
          )
          .toList(growable: false),
    );
  }

  Future<Song?> generate(SongGenerationResult result) async {
    if (state.isRunning) return null;
    final settings = ref.read(settingsControllerProvider).value;
    if (settings == null) return null;
    state = MusicGenerationState(
      isRunning: true,
      currentTitle: result.title,
      statusVisible: true,
    );
    _setStep(GenerationStepKind.promptCaptured, GenerationStepStatus.complete);
    _setStep(GenerationStepKind.lyricsGenerated, GenerationStepStatus.complete);
    _setStep(GenerationStepKind.tagsGenerated, GenerationStepStatus.complete);
    _setStep(
      GenerationStepKind.musicRendering,
      GenerationStepStatus.processing,
      'Queued in ComfyUI',
    );
    try {
      final comfy = ref.read(comfyUiServiceProvider);
      final graph = comfy.buildWorkflow(result, settings);
      final promptId = await comfy.queue(settings.comfyUiUrl, graph);
      _setStep(
        GenerationStepKind.musicRendering,
        GenerationStepStatus.processing,
        'Rendering audio…',
      );
      final output = await comfy.waitForOutput(
        settings.comfyUiUrl,
        promptId,
        outputNodeId: settings.outputNodeId,
      );
      final id = const Uuid().v4();
      final audioPath = await ref
          .read(fileStorageProvider)
          .downloadAudio(
            comfy.viewUrl(settings.comfyUiUrl, output),
            songId: id,
            suggestedName: result.title,
          );
      final now = DateTime.now();
      final song = Song(
        id: id,
        title: result.title,
        lyrics: result.lyrics,
        tags: result.tags,
        tagExplanations: result.tagExplanations,
        tagRecommendations: result.tagRecommendations,
        genre: result.genre,
        mood: result.mood,
        language: result.language,
        vocalStyle: result.vocalStyle,
        originalPrompt: ref.read(currentOriginalPromptProvider),
        musicPrompt: result.musicPrompt,
        audioFilePath: audioPath,
        createdAt: now,
        updatedAt: now,
        durationSeconds: result.durationSeconds,
        generationPromptId: promptId,
        workflowName: settings.workflowName,
      );
      if (settings.autoSaveGenerations) {
        await ref.read(songRepositoryProvider).save(song);
      }
      _setStep(
        GenerationStepKind.musicRendering,
        GenerationStepStatus.complete,
      );
      _setStep(GenerationStepKind.trackReady, GenerationStepStatus.complete);
      state = state.copyWith(isRunning: false, savedSong: song);
      ref.read(selectedSongIdProvider.notifier).state = song.id;
      return song;
    } catch (error) {
      _setStep(
        GenerationStepKind.musicRendering,
        GenerationStepStatus.error,
        readableError(error),
      );
      state = state.copyWith(isRunning: false, error: readableError(error));
      return null;
    }
  }
}

final musicGenerationControllerProvider =
    NotifierProvider<MusicGenerationController, MusicGenerationState>(
      MusicGenerationController.new,
    );

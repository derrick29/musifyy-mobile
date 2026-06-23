import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:musifyy/app/providers.dart';
import 'package:musifyy/app/widgets/studio_widgets.dart';
import 'package:musifyy/data/models/models.dart';
import 'package:musifyy/features/music_generation/application/generation_controller.dart';

class GenerationProgressScreen extends ConsumerStatefulWidget {
  const GenerationProgressScreen({super.key});

  @override
  ConsumerState<GenerationProgressScreen> createState() =>
      _GenerationProgressScreenState();
}

class _GenerationProgressScreenState
    extends ConsumerState<GenerationProgressScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final draft = ref.read(currentSongDraftProvider);
      final generation = ref.read(musicGenerationControllerProvider);
      if (draft != null &&
          !generation.isRunning &&
          generation.savedSong == null &&
          generation.error == null) {
        ref.read(musicGenerationControllerProvider.notifier).generate(draft);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(musicGenerationControllerProvider);
    return StudioBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text('Generating Music'),
          actions: const [StudioMenuButton()],
        ),
        body: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Container(
                  width: 156,
                  height: 156,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF9D00FF), Color(0xFFC400A2)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.3),
                        blurRadius: 50,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    size: 62,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),
                StudioWaveform(active: state.isRunning, height: 62),
                const SizedBox(height: 30),
                Expanded(
                  child: GlassCard(
                    child: ListView.separated(
                      itemCount: state.steps.length,
                      separatorBuilder: (_, _) => const Divider(height: 24),
                      itemBuilder: (context, index) {
                        final step = state.steps[index];
                        return Row(
                          children: [
                            _StepIcon(status: step.status),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _label(step.kind),
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  if (step.message != null)
                                    Text(
                                      step.message!,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                if (state.error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    state.error!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                if (state.savedSong != null)
                  GradientButton(
                    label: 'Open track',
                    icon: Icons.play_arrow_rounded,
                    onPressed: () =>
                        context.go('/player/${state.savedSong!.id}'),
                  )
                else if (!state.isRunning)
                  OutlinedButton.icon(
                    onPressed: () {
                      final draft = ref.read(currentSongDraftProvider);
                      if (draft != null) {
                        ref
                            .read(musicGenerationControllerProvider.notifier)
                            .generate(draft);
                      }
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry generation'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _label(GenerationStepKind kind) => switch (kind) {
    GenerationStepKind.promptCaptured => 'Prompt captured',
    GenerationStepKind.lyricsGenerated => 'Lyrics generated',
    GenerationStepKind.tagsGenerated => 'Tags generated',
    GenerationStepKind.musicRendering => 'Music rendering',
    GenerationStepKind.trackReady => 'Track ready',
  };
}

class _StepIcon extends StatelessWidget {
  const _StepIcon({required this.status});
  final GenerationStepStatus status;

  @override
  Widget build(BuildContext context) => switch (status) {
    GenerationStepStatus.pending => const Icon(
      Icons.radio_button_unchecked,
      color: Colors.grey,
    ),
    GenerationStepStatus.processing => SizedBox.square(
      dimension: 22,
      child: CircularProgressIndicator(
        strokeWidth: 2.5,
        color: Theme.of(context).colorScheme.secondary,
      ),
    ),
    GenerationStepStatus.complete => Icon(
      Icons.check_circle,
      color: Theme.of(context).colorScheme.secondary,
    ),
    GenerationStepStatus.error => Icon(
      Icons.error,
      color: Theme.of(context).colorScheme.error,
    ),
  };
}

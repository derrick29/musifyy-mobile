import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart';

class VoicePromptState {
  const VoicePromptState({
    this.isListening = false,
    this.words = '',
    this.error,
  });
  final bool isListening;
  final String words;
  final String? error;
}

class VoicePromptController extends Notifier<VoicePromptState> {
  final SpeechToText _speech = SpeechToText();

  @override
  VoicePromptState build() {
    ref.onDispose(() => _speech.stop());
    return const VoicePromptState();
  }

  Future<void> toggle() async {
    if (state.isListening) {
      await _speech.stop();
      state = VoicePromptState(words: state.words);
      return;
    }
    final permission = await Permission.microphone.request();
    if (!permission.isGranted) {
      state = const VoicePromptState(
        error: 'Microphone permission is required for voice input.',
      );
      return;
    }
    final available = await _speech.initialize(
      onError: (error) =>
          state = VoicePromptState(words: state.words, error: error.errorMsg),
      onStatus: (status) {
        if (status == 'done' || status == 'notListening') {
          state = VoicePromptState(words: state.words);
        }
      },
    );
    if (!available) {
      state = const VoicePromptState(
        error: 'Speech recognition is not available on this device.',
      );
      return;
    }
    state = VoicePromptState(isListening: true, words: state.words);
    await _speech.listen(
      onResult: (result) => state = VoicePromptState(
        isListening: !result.finalResult,
        words: result.recognizedWords,
      ),
      listenOptions: SpeechListenOptions(
        partialResults: true,
        cancelOnError: true,
      ),
    );
  }
}

final voicePromptControllerProvider =
    NotifierProvider<VoicePromptController, VoicePromptState>(
      VoicePromptController.new,
    );

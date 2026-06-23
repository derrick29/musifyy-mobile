import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:musifyy/app/app.dart';
import 'package:musifyy/core/logging/app_logger.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.musifyy.musifyy.audio',
    androidNotificationChannelName: 'Musifyy playback',
    androidNotificationOngoing: true,
  );
  configureLogging();
  runApp(const ProviderScope(child: MusifyyApp()));
}

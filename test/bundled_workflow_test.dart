import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'bundled Ace-Step workflow contains the configured injection nodes',
    () async {
      final raw = await rootBundle.loadString(
        'assets/workflows/ace_step_1_5_turbo.json',
      );
      final graph = jsonDecode(raw) as Map<String, dynamic>;
      expect(graph['94']['class_type'], 'TextEncodeAceStepAudio1.5');
      expect(graph['94']['inputs'], containsPair('duration', 120));
      expect(graph['98']['inputs'], containsPair('seconds', 120));
      expect(graph['104']['class_type'], 'SaveAudioMP3');
    },
  );
}

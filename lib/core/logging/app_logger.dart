import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

final appLog = Logger('Musifyy');

void configureLogging() {
  Logger.root.level = kDebugMode ? Level.ALL : Level.WARNING;
  Logger.root.onRecord.listen((record) {
    if (kDebugMode) {
      debugPrint(
        '${record.level.name} ${record.loggerName}: ${record.message}',
      );
    }
  });
}

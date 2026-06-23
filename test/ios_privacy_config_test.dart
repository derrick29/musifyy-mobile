import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('declares Apple Music access required by the iOS audio picker', () {
    final plist = File('ios/Runner/Info.plist').readAsStringSync();

    expect(plist, contains('<key>NSAppleMusicUsageDescription</key>'));
    expect(plist, contains('choose non-DRM audio'));
  });
}

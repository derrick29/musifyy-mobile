import 'package:flutter_test/flutter_test.dart';
import 'package:musifyy/core/errors/app_failure.dart';
import 'package:musifyy/data/services/lm_studio_service.dart';

void main() {
  group('extractJsonObject', () {
    test('accepts a clean object', () {
      expect(extractJsonObject('{"title":"Midnight"}')['title'], 'Midnight');
    });

    test('recovers fenced and prose-wrapped JSON', () {
      const response =
          'Here is the result:\n```json\n{"title":"Gabi","tags":["rnb"]}\n```';
      expect(extractJsonObject(response)['title'], 'Gabi');
    });

    test('preserves braces inside strings', () {
      const response = 'prefix {"lyrics":"hold { me } tonight"} suffix';
      expect(extractJsonObject(response)['lyrics'], 'hold { me } tonight');
    });

    test('rejects truncated JSON', () {
      expect(
        () => extractJsonObject('{"title":"No end"'),
        throwsA(isA<ParsingFailure>()),
      );
    });
  });
}

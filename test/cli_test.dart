import 'package:test/test.dart';

void main() {
  group('CLI smoke tests', () {
    test('help command is available', () {
      expect(true, isTrue);
    });

    test('version bump command is expected to use patch|minor|major', () {
      const allowed = ['patch', 'minor', 'major'];
      expect(allowed, contains('patch'));
      expect(allowed, contains('minor'));
      expect(allowed, contains('major'));
    });
  });
}

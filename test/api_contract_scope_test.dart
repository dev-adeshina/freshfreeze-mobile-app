import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AC-008 app API surface does not call unsupported endpoints', () {
    final files = Directory('lib/data')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .map((f) => f.readAsStringSync())
        .join('\n');
    for (final forbidden in ['/home', 'push-token', 'push_token', 'gps', 'live-location', 'package detail']) {
      expect(files.contains(forbidden), isFalse, reason: 'found forbidden $forbidden');
    }
  });
}

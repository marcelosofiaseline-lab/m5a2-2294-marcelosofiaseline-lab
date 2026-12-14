import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

// Runs lib/archetypes.dart the way `dart run lib/archetypes.dart` does, types a
// small cast into it, and checks what main() prints.
Future<ProcessResult> runProgram(String path, String input) async {
  final process = await Process.start(Platform.resolvedExecutable, ['run', path]);
  process.stdin.write(input);
  await process.stdin.close();
  final out = process.stdout.transform(utf8.decoder).join();
  final err = process.stderr.transform(utf8.decoder).join();
  final code = await process.exitCode.timeout(const Duration(seconds: 90));
  return ProcessResult(process.pid, code, await out, await err);
}

void main() {
  group('main() in lib/archetypes.dart', () {
    test('lib/archetypes.dart exists and declares main()', () {
      final file = File('lib/archetypes.dart');
      expect(file.existsSync(), isTrue, reason: 'Keep your program in lib/archetypes.dart.');
      expect(file.readAsStringSync(), matches(RegExp(r'\bmain\s*\(')),
          reason: 'lib/archetypes.dart needs a main() function so `dart run` can start it.');
    });

    test('prints each opener, skips an unknown archetype and names the most charming', () async {
      // Partner, affection, how many characters, then "type name" for each.
      const input = 'Light\n60\n4\n'
          'tsundere Asuka\n'
          'kuudere Rei\n'
          'tantei L\n'
          'genki Mikan\n';
      final result = await runProgram('lib/archetypes.dart', input);
      expect(result.exitCode, equals(0),
          reason: '`dart run lib/archetypes.dart` must finish without an error.\n${result.stderr}');
      final output = result.stdout as String;
      expect(output, contains("Asuka: It's not like I wanted to talk to Light!"));
      expect(output, contains('Rei: Hello, Light.'));
      expect(output, contains('Unknown archetype: tantei'), reason: 'Report an unknown type and keep going.');
      expect(output.trim().split('\n').last, equals('Most charming: Asuka'),
          reason: 'End with the most charming character.');
    }, timeout: const Timeout(Duration(minutes: 2)));
  });
}

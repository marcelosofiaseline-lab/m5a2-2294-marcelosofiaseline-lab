import 'dart:io';

import 'package:m5a2/archetypes.dart';
import 'package:test/test.dart';

void main() {
  group('Each archetype follows its own rules', () {
    test('a tsundere opens with a denial', () {
      expect(Tsundere('Asuka').opener('Shinji'), equals("Asuka: It's not like I wanted to talk to Shinji!"));
    });
    test('a kuudere opens calmly', () {
      expect(Kuudere('Rei').opener('Shinji'), equals('Rei: Hello, Shinji.'));
    });
    test('a genki character opens with energy', () {
      expect(Genki('Mikan').opener('Natsume'), equals("Mikan: Hi Natsume! Let's go on an adventure!"));
    });
    test('a tsundere shows 10 charm below 50 affection and double the affection from 50', () {
      final t = Tsundere('Asuka');
      expect([t.charm(0), t.charm(49), t.charm(50), t.charm(80)], equals([10, 10, 100, 160]));
    });
    test('a kuudere shows half the affection plus 20', () {
      final k = Kuudere('Rei');
      expect([k.charm(0), k.charm(41), k.charm(100)], equals([20, 40, 70]));
    });
    test('a genki character shows the affection plus 5', () {
      final g = Genki('Mikan');
      expect([g.charm(0), g.charm(60)], equals([5, 65]));
    });
  });

  group('Working with a mixed list', () {
    final cast = <Archetype>[Tsundere('Asuka'), Kuudere('Rei'), Genki('Mikan')];

    test('Archetype is abstract with abstract opener and charm', () {
      final source = File('lib/archetypes.dart').readAsStringSync();
      expect(source, matches(RegExp(r'abstract\s+class\s+Archetype')), reason: 'Keep Archetype abstract.');
      expect(source, matches(RegExp(r'String\s+opener\s*\([^)]*\)\s*;')), reason: 'opener has no body in Archetype.');
      expect(source, matches(RegExp(r'int\s+charm\s*\([^)]*\)\s*;')), reason: 'charm has no body in Archetype.');
    });

    test('openers lists each opener in order', () {
      expect(openers(cast, 'Light'), equals([
        "Asuka: It's not like I wanted to talk to Light!",
        'Rei: Hello, Light.',
        "Mikan: Hi Light! Let's go on an adventure!",
      ]));
    });

    test('totalCharm adds every charm at one affection level', () {
      expect(totalCharm(cast, 60), equals(120 + 50 + 65));
      expect(totalCharm([], 60), equals(0));
    });

    test('mostCharming returns the character with the highest charm', () {
      expect(mostCharming(cast, 60)?.name, equals('Asuka'));
      expect(mostCharming(cast, 10)?.name, equals('Rei'));
    });

    test('mostCharming returns the first one on a tie and null for an empty list', () {
      expect(mostCharming([Genki('A'), Genki('B')], 30)?.name, equals('A'));
      expect(mostCharming([], 30), isNull);
    });
  });
}

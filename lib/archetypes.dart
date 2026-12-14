// M5A2 Kilig: Archetypes. Replace each placeholder body.
// Read README.md for the rules. The tests call these classes directly.
import 'dart:io';

abstract class Archetype {
  final String name;
  Archetype(this.name);

  String opener(String partner);

  int charm(int affection);
}

class Tsundere extends Archetype {
  Tsundere(super.name);

  @override
  String opener(String partner) =>
      "$name: It's not like I wanted to talk to $partner!";

  @override
  int charm(int affection) => affection < 50 ? 10 : affection * 2;
}

class Kuudere extends Archetype {
  Kuudere(super.name);

  @override
  String opener(String partner) => '$name: Hello, $partner.';

  @override
  int charm(int affection) => (affection ~/ 2) + 20;
}

class Genki extends Archetype {
  Genki(super.name);

  @override
  String opener(String partner) =>
      "$name: Hi $partner! Let's go on an adventure!";

  @override
  int charm(int affection) => affection + 5;
}

Archetype? mostCharming(List<Archetype> characters, int affection) {
  if (characters.isEmpty) {
    return null;
  }

  Archetype best = characters.first;
  int bestCharm = best.charm(affection);

  for (final character in characters.skip(1)) {
    final currentCharm = character.charm(affection);
    if (currentCharm > bestCharm) {
      best = character;
      bestCharm = currentCharm;
    }
  }

  return best;
}

int totalCharm(List<Archetype> characters, int affection) {
  var sum = 0;
  for (final character in characters) {
    sum += character.charm(affection);
  }
  return sum;
}

List<String> openers(List<Archetype> characters, String partner) {
  return characters.map((character) => character.opener(partner)).toList();
}

Archetype? _createArchetype(String type, String name) {
  switch (type.toLowerCase()) {
    case 'tsundere':
      return Tsundere(name);
    case 'kuudere':
      return Kuudere(name);
    case 'genki':
      return Genki(name);
    default:
      return null;
  }
}

void main() {
  final partner = stdin.readLineSync()?.trim() ?? '';
  final affection = int.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;
  final count = int.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;

  final characters = <Archetype>[];

  for (var i = 0; i < count; i++) {
    final line = stdin.readLineSync();
    if (line == null) break;

    final trimmed = line.trim();
    if (trimmed.isEmpty) continue;

    final spaceIndex = trimmed.indexOf(' ');
    final type = spaceIndex == -1 ? trimmed : trimmed.substring(0, spaceIndex);
    final name = spaceIndex == -1
        ? ''
        : trimmed.substring(spaceIndex + 1).trim();

    final archetype = _createArchetype(type, name);
    if (archetype == null) {
      print('Unknown archetype: $type');
    } else {
      characters.add(archetype);
    }
  }

  for (final line in openers(characters, partner)) {
    print(line);
  }

  final winner = mostCharming(characters, affection);
  if (winner != null) {
    print('Most charming: ${winner.name}');
  }
}
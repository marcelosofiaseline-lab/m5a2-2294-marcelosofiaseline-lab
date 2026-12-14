// M5A2 Kilig: Archetypes. Replace each placeholder body.
// Read README.md for the rules. The tests call these classes directly.

abstract class Archetype {
  final String name;
  Archetype(this.name);

  /// How this character opens a conversation with [partner].
  String opener(String partner);

  /// How much charm this character shows at an [affection] level from 0 to 100.
  int charm(int affection);
}

class Tsundere extends Archetype {
  Tsundere(super.name);

  @override
  String opener(String partner) => '';

  @override
  int charm(int affection) => 0;
}

class Kuudere extends Archetype {
  Kuudere(super.name);

  @override
  String opener(String partner) => '';

  @override
  int charm(int affection) => 0;
}

class Genki extends Archetype {
  Genki(super.name);

  @override
  String opener(String partner) => '';

  @override
  int charm(int affection) => 0;
}

Archetype? mostCharming(List<Archetype> characters, int affection) {
  return null;
}

int totalCharm(List<Archetype> characters, int affection) {
  return 0;
}

List<String> openers(List<Archetype> characters, String partner) {
  return [];
}

// The console program. Read README.md for what it must ask and print.
// Run it with: dart run lib/archetypes.dart
void main() {
  print('Kilig archetypes: not built yet');
}

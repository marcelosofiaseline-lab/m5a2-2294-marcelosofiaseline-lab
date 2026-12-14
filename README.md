# M5A2: Kilig: Archetypes

**Kind:** take-home practice. Do it on your own time before the next meeting. Searching, AI and helping each other are allowed, because this is practice; record what you used in `SOURCES-AND-ASSISTANCE.md`. The lab exam is closed book, so make sure you understand every line you submit.

**Kilig** now sorts its characters into anime archetypes. Every character opens a conversation, but a tsundere, a kuudere and a genki character each do it differently, and each shows charm by its own rule. The demo used shapes whose area came from their own fields; here the rule changes with the class and also depends on a number you pass in. It uses the abstraction from the demo on a new domain.

## Before you start

Follow the [setup guide](SETUP.md) to create and clone your private repository, exactly as in M1A0. The repository is named `m5a2-CLASSCODE-USERNAME`.

## What to build

In `lib/archetypes.dart`, the abstract class `Archetype` and its three subclasses are already declared with placeholder bodies. Fill in the rules. The tests call everything directly.

- `Tsundere.opener(partner)` returns `NAME: It's not like I wanted to talk to PARTNER!`. Its `charm(affection)` is 10 when the affection is below 50, and twice the affection from 50 up.
- `Kuudere.opener(partner)` returns `NAME: Hello, PARTNER.`. Its `charm(affection)` is half the affection, rounded down, plus 20.
- `Genki.opener(partner)` returns `NAME: Hi PARTNER! Let's go on an adventure!`. Its `charm(affection)` is the affection plus 5.
- `List<String> openers(List<Archetype> characters, String partner)`: every opener, in list order.
- `int totalCharm(List<Archetype> characters, int affection)`: the sum of every charm, or 0 for an empty list.
- `Archetype? mostCharming(List<Archetype> characters, int affection)`: the character with the highest charm. On a tie, the first one in the list. `null` for an empty list.

`main()` reads a partner's name, an affection number, how many characters to add, and then one line per character in the form `type name`, where the type is `tsundere`, `kuudere` or `genki`. It prints every opener. For a type it does not know it prints `Unknown archetype: TYPE` and goes on. Its last line is `Most charming: NAME`.

Run your program with:

```sh
dart run lib/archetypes.dart
```

## Concepts to research

- Abstract methods with parameters: how an abstract method says what each subclass must accept.
- The same method with different rules: keeping each archetype's rule inside its own class.
- Picking the best: finding the item in a list with the highest computed value, and breaking a tie.
- Integer division in Dart.

## How it is graded

10 test points for correctness: each rule is tested at its edges (49 and 50 affection, a tie, an empty list), and the tests also run `lib/archetypes.dart` with a cast that includes an unknown type. 10 rubric points for logical design (10, 7, 4 or 1): where each rule lives, and whether the code that loops over characters knows nothing about their types.

Every activity also checks `student.json`: fill in your full name, student number, school email, class code, GitHub username, `room` and `pcNumber`, all as text.

## Check and save your work

```sh
dart analyze
dart test
```

The tests in your repository are a guide. The instructor grades from the course's own copy of the tests, so do not edit the tests to make them pass.

```sh
git status
git add lib/ student.json SOURCES-AND-ASSISTANCE.md
git commit -m "Complete M5A2"
```

In VS Code, open **Source Control** and choose **Push**, then check that the commit appears on GitHub.

## Submit the exact commit link in Canvas

Open your repository's commit history on GitHub, open the commit with your finished work, copy its full URL (it contains **/commit/**), and submit it in the Canvas assignment for M5A2 using the Website URL option. Submit the commit page, not the repository home page or a screenshot.

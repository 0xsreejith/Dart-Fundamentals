// Topic: Encapsulation with Unmodifiable Collections
//
// Keep a private list (`_siblings`) inside a class and expose a read-only
// `UnmodifiableListView` getter. That way outside code can READ it,
// but CANNOT accidentally add/remove items.

import 'dart:collection';

void main() {
  final person = Person(
    name: 'John',
    siblings: [
      Person(name: 'Jane'),
    ],
  );

  print(person.siblings); // [Person: Jane]

  // Outside code cannot modify `person.siblings`:
  try {
    person.siblings?.add(Person(name: 'Jill'));
  } catch (e) {
    print('Blocked modification: $e');
  }
}

class Person {
  final String name;
  final List<Person>? _siblings;

  UnmodifiableListView<Person>? get siblings =>
      _siblings == null ? null : UnmodifiableListView(_siblings);

  Person({
    required this.name,
    List<Person>? siblings,
  }) : _siblings = siblings == null ? null : List.of(siblings);

  @override
  String toString() => 'Person: $name';
}

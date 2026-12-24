// Topic: Spread Operator (`...` and `...?`) with Collections
//
// `...` unpacks all items from one List, Set, or Map into a new collection.
// `...?` safely unpacks a nullable collection (does nothing if it is null).

void main() {
  // 1. Spread with Lists
  const names1 = ['Foo1', 'Bar1', 'Baz1'];
  const names2 = ['Foo2', 'Bar2', 'Baz2'];
  final allNames = [...names1, ...names2];
  print(allNames); // [Foo1, Bar1, Baz1, Foo2, Bar2, Baz2]

  // 2. Null-aware spread (`...?`)
  List<String>? extraNames;
  final combined = ['Start', ...?extraNames, 'End'];
  print(combined); // [Start, End]

  // 3. Spread with Maps (always create a new Map copy without mutating original)
  const info = {'name': 'Foo', 'age': 20};
  final updatedInfo = {...info, 'weight': 80};
  print(info); // {name: Foo, age: 20} (unchanged!)
  print(updatedInfo); // {name: Foo, age: 20, weight: 80}
}

// Topic: Mapping Lists to Iterables
//
// `.map()` transforms each item in a List and returns a lazy Iterable.
// Use `.toList()` if you want a regular List back.

void main() {
  const names = ['John', 'Jane', 'Jill', 'Jack'];

  // `upperCaseNames` is an Iterable<String>, NOT a List<String>
  final upperCaseNames = names.map((name) {
    print('Mapping $name');
    return name.toUpperCase();
  });

  // Only maps the first 2 items because of `.take(2)`!
  for (final name in upperCaseNames.take(2)) {
    print(name);
  }

  // Convert the whole result to a List
  final asList = names.map((name) => name.length).toList();
  print(asList); // [4, 4, 4, 4]
}

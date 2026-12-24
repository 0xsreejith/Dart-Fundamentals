// Topic: Iterables
//
// An Iterable is a collection you can loop over one item at a time.
// Unlike a List, an Iterable is LAZY: it only creates items when you ask for them!

void main() {
  final iterable = Iterable.generate(
    20,
    (i) => getName(i),
  );

  // Notice `getName()` is only called 2 times, NOT 20 times!
  for (final name in iterable.take(2)) {
    print(name);
  }
}

String getName(int i) {
  print('getName($i) called');
  return 'John #$i';
}

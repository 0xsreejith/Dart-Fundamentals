// Topic: Synchronous Generators (`sync*`, `yield`, `yield*`)
//
// A `sync*` function produces an `Iterable` lazily—one item at a time.
// - `yield` outputs a single item.
// - `yield*` outputs all items from another Iterable/generator.

void main() {
  for (final name in getNames()) {
    print(name);
  }
}

Iterable<String> getNames() sync* {
  print('Producing Bob');
  yield 'Bob';
  print('Producing Alice');
  yield 'Alice';
  print('Producing Joe');
  yield 'Joe';
  print('Producing template names');
  yield* templateNames();
}

Iterable<String> templateNames() sync* {
  yield 'Foo';
  yield 'Bar';
  yield 'Baz';
}

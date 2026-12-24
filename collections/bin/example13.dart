// Topic: Collection Comprehensions (`if` and `for` inside Lists/Sets/Maps)
//
// You can use `if` and `for` directly inside `[...]` or `{...}` to build
// collections cleanly in one place!

void main() {
  const string = 'abracadabra';

  // 1. `for` + `if` inside a Set: collect all letters except 'a', 'b', 'c'
  final result = {
    for (final char in string.split(''))
      if (!'abc'.contains(char)) char,
  };
  print(result); // {r, d}

  // 2. `for` + `if` inside a List: keep only even numbers
  final allNumbers = Iterable.generate(10);
  final evenNumbers = [
    for (final number in allNumbers)
      if (number % 2 == 0) number,
  ];
  print(evenNumbers); // [0, 2, 4, 6, 8]

  // 3. `for` inside a Map: map each name to its length
  const names = ['John', 'Jane', 'Jack'];
  final nameLengths = {
    for (final name in names) name: name.length,
  };
  print(nameLengths); // {John: 4, Jane: 4, Jack: 4}
}

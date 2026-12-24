void main() {
  const names = [
    "sreejith",
    "anand",
    "vipin",
    "ashwin",
    "Babu",
    "Bilal",
    "Binu",
    "boney",
  ];

  for (final name in names) {
    print(name);
  }

  print("--------------------");
  for (final name in names.reversed) {
    print(name);
  }

  if (names.contains('vipin')) {
    print("vipin in the list");
  }

  // Using an inline arrow function
  names.where((name) => name.startsWith('a')).forEach(print);

  // Passing your helper function (no parentheses!)
  final namesStartingWithB = names.where(startWithB);
  print(namesStartingWithB); // (Babu)

  print("-----------------------");
  for (final name in names.where((String name) => name.startsWith('B'))) {
    print(name);
  }
  print("----------------------");
  try {
    print(names[8]);
  } catch (e) {
    print(e);
  }
  print("----------------------");
  names.sublist(1).forEach(((element) => {}));
  print("------------------------");
  final ages = [10, 20, 22, 24, 23];
  ages.add(10);
  print(ages);
  print("--------------------------");
  ['foo', 'bar', 'baz'].map((str) => str.length); // str.toUpperCase()

print("----------------------------");
// fold: Combines all items in a collection into a single value,
// starting from an initial value (safe on empty lists).
  final List<int> nums = [];
  final sum = nums.fold(0, (previousValue, currentValue) {
    return previousValue + currentValue;
  });
  print(sum);
  print("----------------------");
  
}

bool startWithB(String value) {
  return value.startsWith('B');
}

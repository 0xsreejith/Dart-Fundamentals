// Topic: Maps (Key -> Value pairs)
//
// A Map stores data as `key: value` pairs (like a dictionary or phonebook).
// Keys must be unique; values can repeat.

void main() {
  final info = {
    'name': 'Foo',
    'age': 10,
  };
  print(info); // {name: Foo, age: 10}
  print(info['name']); // Foo
  print(info['age']); // 10

  print('---');
  print(info.keys); // (name, age)
  print(info.values); // (Foo, 10)

  // Add a new key ONLY if it doesn't exist yet
  info.putIfAbsent('height', () => 180);
  info.putIfAbsent('height', () => 200); // Ignored because 'height' exists!
  print(info);

  // Update or add directly
  info['height'] = 190;
  print(info['height']); // 190

  // Check if a key exists
  if (info.containsKey('name')) {
    print('Name is ${info['name']}');
  }

  // Missing key returns null (does not crash)
  print(info['weight']); // null

  // Loop through key-value pairs
  for (final entry in info.entries) {
    print('${entry.key}: ${entry.value}');
  }
}

// Topic 6: Default Value for Named Parameters
//
// You can give a named parameter a default value using `=`.
// If the caller skips it, Dart uses the default value instead of null.

void main() {
  describe(); // Hello, world!
  describe(something: null); // null
  describe(something: 'Dart'); // Dart
}

void describe({String? something = 'Hello, world!'}) {
  print(something);
}

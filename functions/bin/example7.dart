// Topic 7: Non-Optional Named Parameters with Default Values
//
// If a named parameter has a default value, you do NOT need `?`!
// Because it has a default, it can NEVER be null (unless you allow `?`).

void main() {
  doSomethingWith(); // Hello, Bar!
  doSomethingWith(name: 'Foo'); // Hello, Foo!
  // doSomethingWith(name: null); // ERROR: name cannot be null!
}

void doSomethingWith({String name = 'Bar'}) {
  print('Hello, $name!');
}

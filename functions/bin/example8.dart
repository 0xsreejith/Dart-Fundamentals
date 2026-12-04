// Topic 8: Required Named Parameters
//
// Add `required` before a named parameter when the caller MUST pass it.
// Required parameters cannot have a default value.

void main() {
  // doSomething(); // ERROR: `name` is required!
  doSomething(name: 'Alice'); // Hello, Alice!
}

void doSomething({required String name}) {
  print('Hello, $name!');
}

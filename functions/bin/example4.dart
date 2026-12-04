// Topic 4: No Return Values (`void`)
//
// Use `void` when a function does some work (like printing) and does NOT
// send a value back.
// You cannot store the result of a `void` function in a variable.

void main() {
  greet('Alice');

  // Error: This expression has a type of 'void' so its value can't be used.
  // final result = greet('Alice');
}

void greet(String name) {
  print('Hello, $name!');
}

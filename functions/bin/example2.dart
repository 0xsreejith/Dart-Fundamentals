// Topic 2: Omitting Return Types
//
// If you forget to write a return type, Dart treats it as `dynamic` by default.
// Good habit: ALWAYS write the return type (`void`, `int`, `String`, etc.)
// so your code is clear and safe.

void main() {
  printHello();
 
}

// Bad: missing return type (defaults to dynamic, linter warns you)
// printHello() { print('Hello'); }

// Good: explicit `void` return type
void printHello() {
  print('Hello');
}

// printWork(){
//   print("Hiii");
// } 
void printWork(){
  print("HIII");
}



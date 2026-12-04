// Topic 1: Lazy Initialization and Errors
//
// `late` means: "I will give this variable a value LATER, before using it."
// If you try to read a `late` variable before giving it a value, Dart crashes!

/*
  The late keyword in Dart is used to defer the initialization of a variable and to support 
  lazy initialization. If an uninitialized late variable is accessed, it throws a runtime error.
*/

late String name;

void main() {
  // If you uncomment the line below, it crashes because `name` has no value yet:
  // print(name); // LateInitializationError!

  // Give it a value first, then use it:
  name = 'Dart';
  print(name); // Output: Dart
}

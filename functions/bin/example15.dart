// Topic 15: Functions as First-Class Citizens
//
// In Dart, functions are values—just like numbers or strings!
// You can:
//   1. Store a function in a variable.
//   2. Pass a function as an argument into another function.

void main() {
  // 1. Store a function in a variable
  final myAdd = add;
  print(myAdd(2, 3)); // 5

  // 2. Pass a function into another function
  print(performOperation(10, 5, add)); // 15
  print(performOperation(10, 5, subtract)); // 5
}

int add(int a, int b) => a + b;
int subtract(int a, int b) => a - b;

int performOperation(int a, int b, int Function(int, int) operation) {
  return operation(a, b);
}

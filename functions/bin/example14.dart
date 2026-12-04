// Topic 14: The `return` Keyword
//
// `return` sends a value back from the function and stops running it.
// For short 1-line functions, you can use `=>` (arrow syntax) instead of `{ return ...; }`.

void main() {
  print(add(10, 20)); // 30
  print(multiply(4, 5)); // 20
}

int add(int a, int b) {
  return a + b;
}

// Short arrow syntax (same as `{ return a * b; }`):
int multiply(int a, int b) => a * b;

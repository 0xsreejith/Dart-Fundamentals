// Topic 3: Dynamic Return Types
//
// A function with `dynamic` return type can return any type, or nothing (null).
// Avoid `dynamic` when you know the exact type—use `int`, `String`, or `void`.

void main() {
  print(doNothing()); // null
  print(getSomething(true)); // 42
  print(getSomething(false)); // Hello
}

dynamic doNothing() {
  // No return statement -> returns null automatically
}


dynamic getSomething(bool asNumber) {
  if (asNumber) {
    return 42;
  }
  return 'Hello';
}

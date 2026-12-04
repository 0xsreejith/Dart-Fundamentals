// Topic 6: Avoiding a Common Pitfall with Late Variables
//
// Pitfall: Using `late` when a value might actually be missing.
// If you forget to set a `late` variable, your app crashes!
//
// Fix: If a value might be missing, use `?` (nullable) instead of `late`.

void main() {
  // BAD:
  // late String nickname;
  // print(nickname); // Crashes if you forgot to set it!

  // GOOD: Use `?` so it safely starts as null
  String? nickname;
  print(nickname ?? 'No nickname'); // Output: No nickname
}

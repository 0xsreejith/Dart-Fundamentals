// Topic 16: Returning Functions from Functions
//
// Since functions are values, a function can ALSO create and return
// another function!

void main() {
  final addFive = makeAdder(5); // `addFive` is now a function!
  print(addFive(10)); // 15
  print(addFive(20)); // 25

  // Or call it directly in one line:
  print(makeAdder(3)(7)); // 10
}

int Function(int) makeAdder(int numberToAdd) {
  return (int x) => x + numberToAdd;
}

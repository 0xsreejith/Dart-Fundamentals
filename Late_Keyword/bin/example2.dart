// Topic 2: Lazy Initialization to a Function Result
//
// When a `late` variable calls a function, Dart does NOT run that function
// right away. It waits until the FIRST time you actually use the variable.

void main() {
  print('1. Before creating late variable');

  late String name = getName(); // getName() does NOT run here!

  print('2. After creating late variable');
  print('3. Using name: $name'); // getName() runs HERE!
  print('4. Using name again: $name'); // Already saved, does NOT run again!
}

String getName() {
  print('   -> getName() ran!');
  return 'Alex';
}

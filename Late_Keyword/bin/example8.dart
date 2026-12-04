// Topic 8: Assigning Late Variables to Non-Late Variables
//
// If you copy a `late` variable into a normal (non-late) variable, Dart MUST
// run the `late` variable right away to get its value. It stops being lazy!

void main() {
  late String lazyName = getName();

  print('Before copying...');
  // Copying into a normal `final` variable runs `getName()` immediately:
  final String normalName = lazyName;
  print('Copied: $normalName');
}

String getName() {
  print('-> getName() ran!');
  return 'Jane Doe';
}

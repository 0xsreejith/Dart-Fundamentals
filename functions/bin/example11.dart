// Topic 11: Positional Parameters
//
// Normal parameters (without `{}` or `[]`) are POSITIONAL parameters.
//   - You do NOT write the parameter name when calling.
//   - You MUST pass them in the exact order they are defined.

void main() {
  sayGoodbye('Foo', 'Bar'); // Foo is person, Bar is otherPerson
  // sayGoodbye('Foo'); // ERROR: missing 2nd argument!
}

void sayGoodbye(String person, String otherPerson) {
  print('Goodbye $person and $otherPerson!');
}

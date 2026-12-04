// Topic 12: Optional Positional Parameters
//
// Put parameters inside `[]` to make them OPTIONAL positional parameters.
// You can skip them when calling, and give them a default value or make them `?`.

void main() {
  makeUpperCase(); // FOO
  makeUpperCase('hello'); // HELLO
  makeUpperCase('hello', 'world'); // HELLO WORLD
}

void makeUpperCase([String name = 'Foo', String? lastName]) {
  print(name.toUpperCase());
  if (lastName != null) {
    print('${name.toUpperCase()} ${lastName.toUpperCase()}');
  }
}

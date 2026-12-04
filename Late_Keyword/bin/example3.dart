// Topic 3: Late Variables in Classes
//
// Inside a class, a `late` property only runs its function when you read it.
// If you never read `description`, `heavyWork()` never runs at all!

void main() {
  final person = Person();
  print('Person created');
  print('Age: ${person.age}');

  // Only now does `heavyWork()` run:
  print('Description: ${person.description}');
}

class Person {
  final int age = 18;
  late String description = heavyWork();

  String heavyWork() {
    print('-> heavyWork() ran!');
    return 'Adult, age $age';
  }
}

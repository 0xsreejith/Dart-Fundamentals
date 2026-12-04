// Topic 9: Avoiding Constructor Initialization of Late Variables
//
// If you assign a `late` variable inside a constructor body, it runs as soon
// as you create the object — so you LOSE lazy initialization!
//
// Instead, initialize it directly on the field (`late final ... = ...`).

void main() {
  final person = Person(firstName: 'John', lastName: 'Doe');
  print('Person created (buildFullName has NOT run yet)');

  // Now it runs because we finally read `fullName`:
  print('Full name: ${person.fullName}');
}

class Person {
  final String firstName;
  final String lastName;

  // GOOD: Initialized here, so it stays lazy until `fullName` is read.
  late final String fullName = _buildFullName();

  Person({required this.firstName, required this.lastName});

  String _buildFullName() {
    print('-> _buildFullName() ran!');
    return '$firstName $lastName';
  }
}

// Topic 4: Late Variable Dependency
//
// One `late` variable can use another `late` variable.
// Neither runs until you read one of them.

void main() {
  final user = User();
  print('User created');

  // Reading `firstName` needs `fullName`, so `_getFullName()` runs now:
  print('First name: ${user.firstName}');
  print('Last name: ${user.lastName}');
}

class User {
  late String fullName = _getFullName();
  late String firstName = fullName.split(' ').first;
  late String lastName = fullName.split(' ').last;

  String _getFullName() {
    print('-> _getFullName() ran!');
    return 'John Doe';
  }
}

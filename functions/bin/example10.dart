// Topic 10: Ordering of Named Parameters
//
// Named parameters can be passed in ANY order!
// That is one of the biggest benefits of named parameters.

void main() {
  describePerson(name: 'Alice', age: 25);
  describePerson(age: 30, name: 'Bob'); // Different order, works fine!
}

void describePerson({required String name, required int age}) {
  print('$name is $age years old.');
}

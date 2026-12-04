// Topic 5: Multiple Assignments of Late Variables
//
// A normal `late` variable (without `final`) can be changed many times.

void main() {
  late String pet;

  pet = 'Dog';
  print(pet); // Dog

  pet = 'Cat';
  print(pet); // Cat
}

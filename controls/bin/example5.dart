void main() {
  describe(1); // int
  describe('Hello'); // String
  describe(3.14); // double
  describe(true); // bool
  describe([1, 2]); // Unknown! (karanam T = List<int>, List alla)
  describe<List>([1]); // List
}

void describe<T>(T value) {
  switch (T) {
    case int:
      print("int");
    case String:
      print("String");
    case double:
      print("double");
    case bool:
      print("bool");
    case List:
      print("List");
    case Map:
      print("Map");
    case Set:
      print("Set");
    case dynamic:
      print("dynamic");
    default:
      print("Unknown");
  }
}

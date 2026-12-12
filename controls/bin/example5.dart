void main() {
  describe(1);
  describe('Hello');
  describe(3.14);
  describe(true);
  describe([1, 2]);
  describe<List<int>>([1, 2]);
  describe({'name': 'Sreejith'});
  describe({1, 2, 3});
}

void describe<T>(T value) {
  if (value is int) {
    print("int");
  } else if (value is String) {
    print("String");
  } else if (value is double) {
    print("double");
  } else if (value is bool) {
    print("bool");
  } else if (value is List) {
    print("List");
  } else if (value is Map) {
    print("Map");
  } else if (value is Set) {
    print("Set");
  } else {
    print("Unknown");
  }
}

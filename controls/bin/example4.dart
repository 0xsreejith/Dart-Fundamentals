void main() {
  List<String> names = ["rahul", "sachin", "rohit", "kohli"];

  // Method 1: Normal increment
  int counter = 0;

  while (counter < names.length) {
    print(names[counter]);
    counter++;
  }

  print("----------------");

  // Method 2: Post-increment
  counter = 0;

  while (counter < names.length) {
    print(names[counter++]);
  }

  print("----------------");

  // Method 3: Pre-increment (start counter at -1)
  counter = -1;

  while (++counter < names.length) {
    print(names[counter]);
  }

  print("----------------");
  // Reverse
  counter = names.length;
  while (--counter >= 0) {
    print(names[counter]);
  }
  print("----------------");

  // Do-While
  counter = 0;
  print("Do While");
  do {
    print(names[counter]);
    counter++;
  } while (counter < names.length);

  print("----------------");
  counter = 0;
  print("Do While With Break");
  do {
    print(names[counter]);
    if (counter == 2) {
      break;
    }
    counter++;
  } while (counter < names.length);

  print("----------------");
  counter = 0;
  print("Do While With Continue");
  do {
    final name = names[counter++];
    if (name == "rohit") {
      continue;
    }
    print(name);
  } while (counter < names.length);
}

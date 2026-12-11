void main() {
  List<String> names = ["rahul", "sachin", "rahul", "kohli"];
  for (int i = 0; i < names.length; i++) {
    print(names[i]);
  }
  print(names.length);
  print("-----ENDED-----");
  for (int j = names.length - 1; j >= 0; j--) {
    print(names[j]);
  }
  // modern for loop
  print("-----MODERN FOR LOOP-----");
  // for (String name in names) {
  //   if (!name.startsWith("r")) {
  //     print(name);
  //   }
  // }
  for (final name in names) {
    if (name.startsWith('r')) {
      continue;
    }
    print(name);
  }
  print("------------");
  for (final name in names) {
    if (name == "sachin") {
      break;
    }
    print(name);
  }
  print("------------");
  for (final name in names.reversed) {
    print(name); // reversed array
  }

  for (int value in Iterable.generate(20)) {
    print(value);
  }
}

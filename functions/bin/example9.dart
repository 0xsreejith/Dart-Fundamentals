// Topic 9: Optionality of Required Named Parameters
//
// `required int? age` means:
//   - You MUST pass `age:` when calling the function (it is required).
//   - AND the value you pass CAN be `null` (it is nullable).

void main() {
  // doSomethingWithAge(); // ERROR: `age` is required!
  doSomethingWithAge(age: null); // OK: passed null explicitly
  doSomethingWithAge(age: 25); // OK: passed 25
}

void doSomethingWithAge({required int? age}) {
  if (age != null) {
    print('In 2 years you will be ${age + 2}.');
  } else {
    print('You did not share your age.');
  }
}

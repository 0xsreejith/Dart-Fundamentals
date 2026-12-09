// Topic 1: Anatomy of a Function
//
// A function has 4 main parts:
//   1. Return type  (what it gives back, e.g. `void` or `int`)
//   2. Name         (e.g. `sayHello`)
//   3. Parameters   (inputs inside `()`, can be empty)
//   4. Body         (code inside `{}`)

void main() {
  sayHello();
  final sum = add(2, 3);
  print(sum); // 5
  printHello();
}
void printHello(){
  print("Wow!!");
}

void sayHello() {
  print('Hello World');
}

int add(int a, int b) {
  return a + b;
}

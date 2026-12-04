// Topic 5: Named Parameters
//
// Put parameters inside `{}` to make them NAMED parameters.
// When calling the function, you write the parameter name: `sayHelloTo(name: 'Bob')`.
// By default, named parameters are optional, so they must be nullable (`?`)
// unless you give them a default value or mark them `required`.

void main() {
  sayHelloTo(); // name is null
  sayHelloTo(name: null); // name is null
  sayHelloTo(name: 'Bob'); // Hello, Bob!
}

void sayHelloTo({String? name}) {
  print('Hello, $name!');
}

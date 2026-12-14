void main() {
  const info = {
    'name': 'john',
    'age': 30,
    'height': 166,
    'isStudent': false,
    'address': {'street': 'main street', 'city': 'Nairobi', 'country': 'Kenya'},
  };
  for (final item in info.entries) {
    print('${item.key} is ${item.value}');  
  }
}

// Topic: Unmodifiable Map Views
//
// `UnmodifiableMapView` wraps a Map so nobody can add, update, or remove
// keys/values through that view.

import 'dart:collection';

void main() {
  final info = {
    'name': 'John',
    'age': 30,
  };

  final readOnlyInfo = UnmodifiableMapView(info);
  print(readOnlyInfo['name']); // John

  // Trying to modify `readOnlyInfo` throws UnsupportedError:
  try {
    readOnlyInfo['age'] = 31;
  } catch (e) {
    print('Cannot modify: $e');
  }
}

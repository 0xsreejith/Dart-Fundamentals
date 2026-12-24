// Topic: Unmodifiable List Views
//
// `UnmodifiableListView` wraps a List so nobody can add, remove, or change
// items through that view. Trying to modify it throws an error at runtime.

import 'dart:collection';

void main() {
  final names = ['John', 'Jane'];
  names.add('Jack'); // Original list CAN still be modified

  final readOnlyNames = UnmodifiableListView(names);
  print(readOnlyNames); // [John, Jane, Jack]

  // Trying to modify `readOnlyNames` throws UnsupportedError:
  try {
    readOnlyNames.add('Jill');
  } catch (e) {
    print('Cannot modify: $e');
  }
}

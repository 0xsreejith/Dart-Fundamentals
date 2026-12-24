// Topic: Extending ListBase to Create a Safer List
//
// A normal List crashes if you access an index that doesn't exist (like `list[99]`)
// or call `.first` / `.last` on an empty list.
// By extending `ListBase<T>`, we can return a safe default value instead of crashing!

import 'dart:collection';

void main() {
  const notFound = 'NOT_FOUND';
  const defaultString = '';

  final myList = SafeList(
    defaultValue: defaultString,
    absentValue: notFound,
    values: ['Bar', 'Baz'],
  );

  print(myList[0]); // Bar
  print(myList[10]); // NOT_FOUND (no crash!)

  myList.length = 4;
  print(myList); // [Bar, Baz, '', '']

  myList.length = 0;
  print(myList.first); // NOT_FOUND (no crash!)
  print(myList.last); // NOT_FOUND (no crash!)
}

class SafeList<T> extends ListBase<T> {
  final List<T> _list;
  final T absentValue;
  final T defaultValue;

  SafeList({
    required this.defaultValue,
    required this.absentValue,
    List<T>? values,
  }) : _list = values ?? [];

  @override
  T operator [](int index) =>
      index < _list.length ? _list[index] : absentValue;

  @override
  void operator []=(int index, T value) => _list[index] = value;

  @override
  int get length => _list.length;

  @override
  set length(int newLength) {
    if (newLength <= _list.length) {
      _list.length = newLength;
    } else {
      _list.addAll(
        List.filled(newLength - _list.length, defaultValue),
      );
    }
  }

  @override
  T get first => _list.isNotEmpty ? _list.first : absentValue;

  @override
  T get last => _list.isNotEmpty ? _list.last : absentValue;
}

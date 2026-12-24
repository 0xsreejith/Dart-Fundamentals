// Topic: The `collection` Package (`package:collection/collection.dart`)
//
// Useful extra collection utilities from `package:collection`:
//   - `BoolList`             : memory-efficient list of booleans
//   - `CanonicalizedMap`     : Map with custom key matching (e.g. case-insensitive)
//   - `CombinedIterableView` : one read-only view over multiple Iterables
//   - `CombinedListView`     : one read-only List view over multiple Lists
//   - `CombinedMapView`      : one read-only Map view over multiple Maps

import 'package:collection/collection.dart';

void main() {
  // 1. BoolList
  final boolList = BoolList(5, growable: true);
  boolList[2] = true;
  print('BoolList: $boolList'); // [false, false, true, false, false]

  // 2. CanonicalizedMap (e.g. treat 'foo' and 'FOO' as the same key)
  final info = {'name': 'John', 'Name': 'Jane', 'age': 20};
  final canonicalMap = CanonicalizedMap.from(
    info,
    (key) => key.toLowerCase(),
  );
  print('CanonicalizedMap: $canonicalMap'); // {Name: Jane, age: 20}

  // 3. CombinedListView (merges lists without copying; updates live)
  final list1 = [1, 2, 3];
  final list2 = [4, 5, 6];
  final combinedList = CombinedListView([list1, list2]);
  list1.add(99);
  print('CombinedListView: $combinedList'); // [1, 2, 3, 99, 4, 5, 6]

  // 4. CombinedMapView (first matching key wins)
  final map1 = {'a': 1, 'b': 2};
  final map2 = {'b': 20, 'c': 3};
  final combinedMap = CombinedMapView([map1, map2]);
  print('CombinedMapView: $combinedMap'); // {a: 1, b: 2, c: 3}
}

// ============================================================================
// DART OPTIONALS (NULL SAFETY) - COMPLETE BEGINNER GUIDE
// ============================================================================
// "null" means NO VALUE (empty / nothing).
// By default, Dart variables CANNOT be null (Sound Null Safety).
// Add "?" after a type (like String? or int?) to allow null.
// ============================================================================

void main() {
  // --------------------------------------------------------------------------
  // 1. Optionality
  // --------------------------------------------------------------------------
  // An optional (nullable type) uses `?` so a variable can hold a value
  // OR `null` (nothing). Without `?`, Dart does not allow `null`.
  // String name = null; // ERROR: normal String cannot be null

  const String? name = null; // OK: String? can be a String OR null
  print('1. Optionality: $name');
  String? nickname = 'Alex';
  print('1. Nickname: $nickname');
  nickname = null; // Allowed because of "?"
  print('1. Nickname after null: $nickname');

  // --------------------------------------------------------------------------
  // 2. Untyped Null Values
  // --------------------------------------------------------------------------
  // If you write `const x = null;` without a type, Dart doesn't know what
  // type you meant (String? int? double?). Always write the type before `?`.
  // Bad: `const something = null;` -> Dart doesn't know the intended type.
  // Good: Always write the type, like `const double? price = null;`
  const double? price = null;
  print('2. Untyped null avoided, price: $price');

  // --------------------------------------------------------------------------
  // 3. Comparing Optionals
  // --------------------------------------------------------------------------
  // You can check if an optional is `null` using `==` or `!=`.
  // If `age` is `null`, comparing `age == 20` is simply `false`.
  // You can check if an optional is null using == or !=
  int? age = 20;
  age = null;
  if (age == null) {
    print('3. Age is null');
  }
  print('3. Is age == 20? ${age == 20}'); // false

  // --------------------------------------------------------------------------
  // 4. Nullable Default Values
  // --------------------------------------------------------------------------
  // If you create a nullable variable without a value, it starts as `null`.
  // Normal (non-nullable) variables must be given a value before you use them.
  // A nullable variable without an initial value starts as null automatically.
  String? lastName;
  print('4. Default value of lastName: $lastName'); // null

  // --------------------------------------------------------------------------
  // 5. Null-Aware Operators: ?.  ??  ??=
  // --------------------------------------------------------------------------
  // Safe shortcuts for `null`: `?.` avoids crashing, `??` gives a backup
  // value, and `??=` sets a value only if the variable is currently `null`.
  // ?.   -> Safely access something ONLY if it is not null (else returns null)
  // ??   -> Use a fallback value if the left side is null
  // ??=  -> Assign a value ONLY if the variable is currently null
  nullAwareDemo(null);

  // --------------------------------------------------------------------------
  // 6. Nullable Collections
  // --------------------------------------------------------------------------
  // Where you put `?` matters: `List<T?>` allows null items inside the list,
  // `List<T>?` allows the whole list to be null, `List<T?>?` allows both.
  // List<String?>  -> List is NOT null, items CAN be null
  // List<String>?  -> List CAN be null, items are NOT null
  // List<String?>? -> BOTH list and items can be null
  List<String?>? names = ['Alice', null, 'Bob'];
  names.add(null);
  print('6. List with null items: $names');

  names = null;
  print('6. Safe list length: ${names?.length}'); // null

  // --------------------------------------------------------------------------
  // 7. Force Unwrapping: !
  // --------------------------------------------------------------------------
  // `!` tells Dart "I am 100% sure this is not null."
  // If you are wrong and it IS `null`, your app crashes immediately.
  // Adding "!" forces Dart to treat an optional as non-null.
  // WARNING: If the value is actually null, your program CRASHES!
  // Example that would crash:
  //   const String? middleName = null;
  //   print(middleName!); // Runtime crash!
  // Safe way: use ?? instead of !
  const String? middleName = null;
  print('7. Safe instead of !: ${middleName ?? 'No middle name'}');

  // --------------------------------------------------------------------------
  // 8. Nullable Type Promotion
  // --------------------------------------------------------------------------
  // Once you check `if (x != null)`, Dart knows `x` is safe inside that `if`
  // block, so you can use it normally without `?.` or `!`.
  // Inside an `if (x != null)` block, Dart automatically knows x is NOT null,
  // so you don't need ?. or ! anymore.
  checkGreeting('Hello');

  // --------------------------------------------------------------------------
  // 9. Combining Null-Aware Operators
  // --------------------------------------------------------------------------
  // You can chain `?.` and `??` together to safely read values and pick
  // the first non-null backup value.
  // Chain ?? to try multiple values in order, or combine ?. with ??
  pickValue(null, 'Dart');

  // --------------------------------------------------------------------------
  // 10. Extending Optional Types
  // --------------------------------------------------------------------------
  // You can add your own helper methods to nullable types (like `Object?`)
  // using `extension`, and call them even when the value is `null`.
  // You can add custom helper methods to nullable types using `extension`.
  String? pet;
  pet.describe(); // This value is null
  pet = 'Cat';
  pet.describe(); // String: Cat

  // --------------------------------------------------------------------------
  // 11. Unwrapping Multiple Optionals
  // --------------------------------------------------------------------------
  // Sometimes you only want to run code if ALL optionals have real values
  // (none of them are `null`). A helper like `withAll` makes this easy.
  // Run code ONLY when all optionals have values (none are null).
  print('11. Both null: ${getFullName(null, null)}'); // Empty
  print('11. One null:  ${getFullName('John', null)}'); // Empty
  print('11. Both set:  ${getFullName('John', 'Doe')}'); // John Doe

  // --------------------------------------------------------------------------
  // 12. Optional flatMap
  // --------------------------------------------------------------------------
  // `flatMap` runs a function on a value ONLY if it is not `null`. If it is
  // `null`, it skips the function and returns `null` safely.
  // Transform an optional ONLY if it is not null; otherwise return null.
  String? first = 'Jane';
  String? last = 'Doe';
  final full =
      first.flatMap((f) => last.flatMap((l) => '$f $l')) ?? 'Missing name';
  print('12. flatMap result: $full'); // Jane Doe

  // --------------------------------------------------------------------------
  // 13. Default Values for Optionals
  // --------------------------------------------------------------------------
  // You can add a helper like `orDefault` to return the real value if it
  // exists, or a default value (`0`, `''`, `false`) when it is `null`.
  // Get the value if present, or a default (0 for int, '' for String, etc.)
  int? count;
  String? title;
  print('13. int default: ${count.orDefault}'); // 0
  print('13. String default: "${title.orDefault}"'); // ""
}

// Helper for #5: Null-aware operators
void nullAwareDemo(String? city) {
  print('5. Safe length (?.): ${city?.length}'); // null (no crash!)
  print('5. Fallback (??): ${city ?? 'Unknown City'}'); // Unknown City

  city ??= 'Tokyo'; // Assigns 'Tokyo' because city was null
  print('5. After ??=: $city'); // Tokyo
}

// Helper for #8: Nullable type promotion
void checkGreeting(String? greeting) {
  if (greeting != null) {
    print('8. Promoted length: ${greeting.length}'); // No ?. needed!
  }
}

// Helper for #9: Combining null-aware operators
void pickValue(String? firstChoice, String? secondChoice) {
  final picked = firstChoice ?? secondChoice ?? 'Default';
  print('9. Picked value: $picked'); // Dart

  final int lengthOrZero = firstChoice?.length ?? 0;
  print('9. Length or zero: $lengthOrZero'); // 0
}

// Helper for #10: Extension on any nullable value (Object?)
extension Describe on Object? {
  void describe() {
    if (this == null) {
      print('10. This value is null');
    } else {
      print('10. $runtimeType: $this');
    }
  }
}

// Helpers for #11: Unwrap multiple optionals together
T? withAll<T>(List<T?> optionals, T Function(List<T>) callback) =>
    optionals.any((e) => e == null) ? null : callback(optionals.cast<T>());

String getFullName(String? firstName, String? lastName) =>
    withAll([firstName, lastName], (names) => names.join(' ')) ?? 'Empty';

// Helper for #12: flatMap on any nullable type T?
extension FlatMap<T> on T? {
  R? flatMap<R>(R? Function(T) callback) {
    final shadow = this;
    if (shadow == null) return null;
    return callback(shadow);
  }
}

// Helper for #13: orDefault on any nullable type T?
extension DefaultValues<T> on T? {
  T get orDefault {
    final shadow = this;
    if (shadow != null) return shadow;
    switch (T) {
      case const (int):
        return 0 as T;
      case const (double):
        return 0.0 as T;
      case const (String):
        return '' as T;
      case const (bool):
        return false as T;
      default:
        throw Exception('No default value for type $T');
    }
  }

}

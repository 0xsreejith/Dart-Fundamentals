// Topic 13: Mixing Various Parameter Styles
//
// You can mix positional parameters with named parameters in the same function.
// Rule: Positional parameters MUST come FIRST, and `{named}` (or `[optional]`)
// parameters MUST come at the END.
// (You cannot have both `{}` and `[]` in the same function.)

void main() {
  describe('Alex', lastName: 'Smith'); // Alex Smith
  describe('Alex'); // Alex null
}

void describe(String firstName, {String? lastName}) {
  print('$firstName $lastName');
}

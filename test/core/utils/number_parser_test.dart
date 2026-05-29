import 'package:flutter_test/flutter_test.dart';
import 'package:toole/core/utils/number_parser.dart';

void main() {
  test('parseNullableDouble returns null for empty and invalid input', () {
    expect(parseNullableDouble(''), isNull);
    expect(parseNullableDouble('abc'), isNull);
  });

  test('parseNullableDouble parses decimals and trims whitespace', () {
    expect(parseNullableDouble(' 12.5 '), 12.5);
    expect(parseNullableDouble('-3.25'), -3.25);
  });
}

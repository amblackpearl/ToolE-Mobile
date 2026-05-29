import 'package:flutter_test/flutter_test.dart';
import 'package:toole/features/scientific_calculator/logic/local_math_engine.dart';

void main() {
  final engine = LocalMathEngine();

  test('evaluates custom base log', () {
    expect(engine.evaluate('log2(64)', angleMode: 'deg').decimalResult, 6);
  });

  test('evaluates implicit multiplication with pi', () {
    expect(engine.evaluate('2π', angleMode: 'deg').decimalResult, closeTo(6.283185307179586, 1e-12));
  });

  test('evaluates sin in degree mode', () {
    expect(engine.evaluate('sin(90)', angleMode: 'deg').decimalResult, closeTo(1, 1e-12));
  });

  test('evaluates parentheses and operator precedence', () {
    expect(engine.evaluate('(2+3)*4', angleMode: 'deg').decimalResult, 20);
  });

  test('invalid log returns error without throwing', () {
    final result = engine.evaluate('log(0)', angleMode: 'deg');
    expect(result.error, 'Cannot divide by zero. Check your inputs.');
  });

  test('solves simple linear equation with steps', () {
    final result = engine.solveEquation('2x + 4 = 10');
    expect(result.steps.length, 3);
    expect(result.steps.last.expression, 'x = 3');
  });
}

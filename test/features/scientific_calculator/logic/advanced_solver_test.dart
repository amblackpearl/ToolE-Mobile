import 'package:flutter_test/flutter_test.dart';
import 'package:toole/features/scientific_calculator/logic/advanced_solver.dart';
import 'package:toole/features/scientific_calculator/logic/local_math_engine.dart';

void main() {
  test('advanced solver returns controlled fallback for advanced algebra systems calculus series and transforms', () {
    const solver = AdvancedSolver();
    for (final input in [
      'x^2+2x+1=0',
      '2x+y=5\nx-y=1',
      r'\int_0^1 x^2 dx',
      r'\sum_{n=1}^{10} n',
      'laplace(x^2)',
    ]) {
      final result = solver.solve(input);
      expect(result.error, 'This requires the advanced solver.');
    }
  });

  test('advanced solver calculates 2x2 determinant locally', () {
    const solver = AdvancedSolver();
    final result = solver.solve(r'\begin{bmatrix}1&2\\3&4\end{bmatrix} det');
    expect(result.decimalResult, -2);
    expect(result.exactResult, '-2');
  });

  test('local engine routes advanced expressions without invalid syntax crash', () {
    final engine = LocalMathEngine();
    expect(engine.evaluate(r'\int_0^1 x^2 dx', angleMode: 'deg').error, 'This requires the advanced solver.');
    expect(engine.evaluate(r'\begin{bmatrix}1&2\\3&4\end{bmatrix} det', angleMode: 'deg').decimalResult, -2);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:toole/features/scientific_calculator/logic/to_eval_parser.dart';
import 'package:toole/features/scientific_calculator/models/advanced_operation.dart';

void main() {
  final parser = ToEvalParser();

  test('converts LaTeX fractions roots powers and constants to local syntax', () {
    expect(parser.parse(r'\frac{7}{3}'), '(7)/(3)');
    expect(parser.parse(r'\sqrt{25}'), 'sqrt(25)');
    expect(parser.parse(r'\sqrt[3]{27}'), 'nthRoot(27,3)');
    expect(parser.parse(r'2\pi'), '2*pi');
    expect(parser.parse(r'x^{2}'), 'pow(x,2)');
  });

  test('normalizes calculator symbols and percentage and factorial', () {
    expect(parser.parse('50%'), '(50/100)');
    expect(parser.parse('5!'), 'factorial(5)');
    expect(parser.parse('2π'), '2*pi');
    expect(parser.parse('2(x+1)'), '2*(x+1)');
    expect(parser.parse('3x'), '3*x');
  });

  test('classifies advanced algebra systems calculus series matrix and transform inputs', () {
    expect(parser.classify('x^2+2x+1=0'), AdvancedOperation.algebra);
    expect(parser.classify('2x+y=5\nx-y=1'), AdvancedOperation.systems);
    expect(parser.classify(r'\int_0^1 x^2 dx'), AdvancedOperation.calculus);
    expect(parser.classify(r'\lim_{x\to0}\frac{\sin x}{x}'), AdvancedOperation.calculus);
    expect(parser.classify(r'\sum_{n=1}^{10} n'), AdvancedOperation.series);
    expect(parser.classify(r'\begin{bmatrix}1&2\\3&4\end{bmatrix}'), AdvancedOperation.matrix);
    expect(parser.classify('laplace(x^2)'), AdvancedOperation.transform);
  });
}

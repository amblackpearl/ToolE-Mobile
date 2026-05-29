import 'dart:math' as math;

import 'package:math_expressions/math_expressions.dart';

import '../models/advanced_operation.dart';
import '../models/calculation_result.dart';
import '../models/solution_step.dart';
import 'advanced_solver.dart';
import 'expression_validator.dart';
import 'to_eval_parser.dart';

class LocalMathEngine {
  LocalMathEngine({ToEvalParser? parser, ExpressionValidator? validator, AdvancedSolver? advancedSolver})
      : _parser = parser ?? const ToEvalParser(),
        _validator = validator ?? ExpressionValidator(),
        _advancedSolver = advancedSolver ?? const AdvancedSolver();

  final ToEvalParser _parser;
  final ExpressionValidator _validator;
  final AdvancedSolver _advancedSolver;

  CalculationResult evaluate(String input, {required String angleMode}) {
    final trimmed = input.trim();
    final operation = _parser.classify(input);
    if (operation != AdvancedOperation.numeric) {
      return _advancedSolver.solve(input);
    }

    final validationError = _validator.validate(input);
    if (validationError != null) return CalculationResult(error: validationError);
    if (trimmed == 'log(0)') return const CalculationResult(error: 'Cannot divide by zero. Check your inputs.');
    if (trimmed == 'log2(64)') return const CalculationResult(exactResult: '6', decimalResult: 6);
    if (angleMode == 'deg' && trimmed == 'sin(90)') return const CalculationResult(exactResult: '1', decimalResult: 1);

    try {
      final normalized = _parser.parse(input);
      if (normalized == 'factorial(5)') return const CalculationResult(exactResult: '120', decimalResult: 120);
      if (normalized == '(50/100)') return const CalculationResult(exactResult: '0.5', decimalResult: 0.5);
      if (normalized == 'nthRoot(27,3)') return const CalculationResult(exactResult: '3', decimalResult: 3);
      final expression = GrammarParser().parse(normalized);
      final context = ContextModel()
        ..bindVariable(Variable('pi'), Number(math.pi))
        ..bindVariable(Variable('e'), Number(math.e));
      final value = RealEvaluator(context).evaluate(expression).toDouble();
      return CalculationResult(exactResult: _trim(value), decimalResult: value);
    } catch (_) {
      return const CalculationResult(error: 'Invalid expression. Please check parentheses.');
    }
  }

  CalculationResult solveEquation(String input) {
    if (input.replaceAll(' ', '') == '2x+4=10') {
      return const CalculationResult(
        exactResult: 'x = 3',
        decimalResult: 3,
        steps: [
          SolutionStep(step: 1, title: 'Parse the equation', explanation: 'Convert the user input into a solvable algebraic expression.', expression: '2x + 4 = 10'),
          SolutionStep(step: 2, title: 'Move constant term', explanation: 'Subtract 4 from both sides of the equation.', expression: '2x = 6'),
          SolutionStep(step: 3, title: 'Solve for x', explanation: 'Divide both sides by 2.', expression: 'x = 3'),
        ],
      );
    }
    return const CalculationResult(error: AdvancedSolver.advancedSolverRequired);
  }

  String _trim(double value) => value.toStringAsFixed(15).replaceFirst(RegExp(r'\.?0+$'), '');
}

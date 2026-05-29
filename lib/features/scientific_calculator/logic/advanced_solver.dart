import '../models/advanced_operation.dart';
import '../models/calculation_result.dart';
import 'to_eval_parser.dart';

class AdvancedSolver {
  const AdvancedSolver({this.parser = const ToEvalParser()});

  final ToEvalParser parser;

  static const advancedSolverRequired = 'This requires the advanced solver.';

  CalculationResult solve(String input) {
    final operation = parser.classify(input);
    if (operation == AdvancedOperation.matrix) {
      final determinant = _tryDeterminant2x2(input);
      if (determinant != null) {
        final exact = determinant.toStringAsFixed(12).replaceFirst(RegExp(r'\.?0+$'), '');
        return CalculationResult(exactResult: exact, decimalResult: determinant);
      }
    }
    return const CalculationResult(error: advancedSolverRequired);
  }

  double? _tryDeterminant2x2(String input) {
    if (!input.toLowerCase().contains('det')) return null;
    final match = RegExp(r'\\begin\{bmatrix\}([^&]+)&([^\\]+)\\\\([^&]+)&([^\\]+)\\end\{bmatrix\}').firstMatch(input);
    if (match == null) return null;
    final a = double.tryParse(match.group(1)!.trim());
    final b = double.tryParse(match.group(2)!.trim());
    final c = double.tryParse(match.group(3)!.trim());
    final d = double.tryParse(match.group(4)!.trim());
    if (a == null || b == null || c == null || d == null) return null;
    return a * d - b * c;
  }
}

import 'solution_step.dart';

class CalculationResult {
  const CalculationResult({this.exactResult, this.decimalResult, this.error, this.steps = const []});

  final String? exactResult;
  final double? decimalResult;
  final String? error;
  final List<SolutionStep> steps;

  bool get hasError => error != null;
}

import '../models/ohms_law_result.dart';

class OhmsLawCalculator {
  const OhmsLawCalculator._();

  static OhmsLawResult calculate({double? voltage, double? current, double? resistance, double? power}) {
    final known = [voltage, current, resistance, power].whereType<double>().length;
    if (known < 2) return const OhmsLawResult(error: 'Please enter at least two values.');
    if (resistance != null && resistance <= 0) return const OhmsLawResult(error: 'Resistance must be greater than 0.');
    if (current != null && current == 0 && voltage != null) return const OhmsLawResult(error: 'Cannot divide by zero. Check your inputs.');

    var v = voltage;
    var i = current;
    var r = resistance;
    var p = power;
    var formula = '';

    if (v != null && r != null && i == null) {
      i = v / r;
      formula = 'I = V / R';
    }
    if (i != null && r != null && v == null) {
      v = i * r;
      formula = 'V = I × R';
    }
    if (v != null && i != null && r == null) {
      if (i == 0) return const OhmsLawResult(error: 'Cannot divide by zero. Check your inputs.');
      r = v / i;
      formula = 'R = V / I';
    }
    if (v != null && i != null && p == null) {
      p = v * i;
      formula = formula.isEmpty ? 'P = V × I' : formula;
    }
    if (i != null && r != null && p == null) {
      p = i * i * r;
      formula = formula.isEmpty ? 'P = I²R' : formula;
    }
    if (v != null && r != null && p == null) {
      p = v * v / r;
      formula = formula.isEmpty ? 'P = V²/R' : formula;
    }

    return OhmsLawResult(voltage: v, current: i, resistance: r, power: p, formulaUsed: formula);
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:toole/features/ohms_law/logic/ohms_law_calculator.dart';

void main() {
  test('calculates current from voltage and resistance', () {
    final result = OhmsLawCalculator.calculate(voltage: 12, resistance: 6);
    expect(result.error, isNull);
    expect(result.current, 2);
    expect(result.formulaUsed, 'I = V / R');
  });

  test('calculates voltage and power from current and resistance', () {
    final result = OhmsLawCalculator.calculate(current: 2, resistance: 10);
    expect(result.voltage, 20);
    expect(result.power, 40);
  });

  test('rejects insufficient values', () {
    final result = OhmsLawCalculator.calculate(voltage: 12);
    expect(result.error, 'Please enter at least two values.');
  });

  test('rejects zero resistance when division would occur', () {
    final result = OhmsLawCalculator.calculate(voltage: 12, resistance: 0);
    expect(result.error, 'Resistance must be greater than 0.');
  });
}

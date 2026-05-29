import 'dart:math' as math;

import '../../../core/utils/tool_result.dart';

class RcTimeConstantCalculator {
  const RcTimeConstantCalculator._();

  static ToolResult calculate({required double resistanceOhms, required double capacitanceFarads}) {
    if (resistanceOhms <= 0 || capacitanceFarads <= 0) return const ToolResult(error: 'Resistance and capacitance must be greater than 0.');
    final tau = resistanceOhms * capacitanceFarads;
    return ToolResult(tauSeconds: tau, fiveTauSeconds: 5 * tau, secondaryValue: 1 / (2 * math.pi * tau), formulaUsed: 'τ = RC, fc = 1/(2πRC)');
  }
}

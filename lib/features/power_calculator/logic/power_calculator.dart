import '../../../core/utils/tool_result.dart';

class PowerCalculator {
  const PowerCalculator._();

  static ToolResult calculate({double? voltage, double? current, double? power, double? hours}) {
    final computedPower = power ?? (voltage != null && current != null ? voltage * current : null);
    final energy = computedPower != null && hours != null ? computedPower * hours : null;
    return ToolResult(power: computedPower, energyWh: energy, formulaUsed: energy != null ? 'E = P × t' : 'P = V × I');
  }
}

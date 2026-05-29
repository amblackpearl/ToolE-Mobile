import '../../../core/utils/tool_result.dart';

class VoltageDividerCalculator {
  const VoltageDividerCalculator._();

  static ToolResult calculate({double? vin, double? r1, double? r2}) {
    if (vin == null || r1 == null || r2 == null) return const ToolResult(error: 'Please enter all values.');
    if (r1 <= 0 || r2 <= 0) return const ToolResult(error: 'Resistance must be greater than 0.');
    final vout = vin * r2 / (r1 + r2);
    if (vout > vin) return const ToolResult(error: 'Vout cannot exceed Vin in a passive divider.');
    return ToolResult(vout: vout, formulaUsed: 'Vout = Vin × R2 / (R1 + R2)');
  }
}

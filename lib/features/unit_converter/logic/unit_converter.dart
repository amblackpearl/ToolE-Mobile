import '../../../core/utils/tool_result.dart';

class UnitConverter {
  const UnitConverter._();

  static const _factors = {
    'V': 1.0,
    'mV': 0.001,
    'Ω': 1.0,
    'kΩ': 1000.0,
    'F': 1.0,
    'µF': 0.000001,
    'nF': 0.000000001,
    'pF': 0.000000000001,
  };

  static ToolResult convert(double value, {required String from, required String to}) {
    final fromFactor = _factors[from];
    final toFactor = _factors[to];
    if (fromFactor == null || toFactor == null) return const ToolResult(error: 'Unsupported unit conversion.');
    final converted = value * fromFactor / toFactor;
    return ToolResult(value: double.parse(converted.toStringAsPrecision(12)), formulaUsed: 'value × source factor / target factor');
  }
}

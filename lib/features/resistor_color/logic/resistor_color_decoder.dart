import '../../../core/utils/tool_result.dart';

class ResistorColorDecoder {
  const ResistorColorDecoder._();

  static const _digits = {'black': 0, 'brown': 1, 'red': 2, 'orange': 3, 'yellow': 4, 'green': 5, 'blue': 6, 'violet': 7, 'grey': 8, 'gray': 8, 'white': 9};
  static const _tolerance = {'brown': 1.0, 'red': 2.0, 'green': 0.5, 'blue': 0.25, 'violet': 0.1, 'grey': 0.05, 'gray': 0.05, 'gold': 5.0, 'silver': 10.0};

  static ToolResult decode(List<String> bands) {
    if (bands.length < 4) return const ToolResult(error: 'Select at least 4 bands.');
    final normalized = bands.map((band) => band.toLowerCase()).toList();
    final first = _digits[normalized[0]];
    final second = _digits[normalized[1]];
    final multiplier = _digits[normalized[2]];
    if (first == null || second == null || multiplier == null) return const ToolResult(error: 'Invalid resistor color.');
    final ohms = (first * 10 + second) * _pow10(multiplier).toDouble();
    return ToolResult(ohms: ohms, tolerancePercent: _tolerance[normalized[3]], formulaUsed: 'Resistance = digits × multiplier');
  }

  static int _pow10(int exponent) {
    var result = 1;
    for (var i = 0; i < exponent; i++) {
      result *= 10;
    }
    return result;
  }
}

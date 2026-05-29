import '../../../core/utils/tool_result.dart';

class CapacitorCodeDecoder {
  const CapacitorCodeDecoder._();

  static ToolResult decode(String code) {
    final normalized = code.trim().toUpperCase();
    final match = RegExp(r'^(\d{3})([A-Z]?)$').firstMatch(normalized);
    if (match == null) return const ToolResult(error: 'Invalid code. Example: 104 or 104K.');
    final digits = match.group(1)!;
    final significant = int.parse(digits.substring(0, 2));
    final multiplier = int.parse(digits.substring(2));
    final pf = significant * _pow10(multiplier).toDouble();
    return ToolResult(picofarads: pf, nanofarads: pf / 1000, microfarads: pf / 1000000, formulaUsed: 'Code = significant digits × 10^multiplier pF');
  }

  static int _pow10(int exponent) {
    var result = 1;
    for (var i = 0; i < exponent; i++) {
      result *= 10;
    }
    return result;
  }
}

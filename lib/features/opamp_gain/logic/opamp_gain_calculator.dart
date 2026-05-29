import '../../../core/utils/tool_result.dart';

class OpAmpGainCalculator {
  const OpAmpGainCalculator._();

  static ToolResult inverting({required double rin, required double rf}) {
    if (rin <= 0) return const ToolResult(error: 'Resistance must be greater than 0.');
    return ToolResult(gain: -rf / rin, formulaUsed: 'Av = -Rf / Rin');
  }

  static ToolResult nonInverting({required double rg, required double rf}) {
    if (rg <= 0) return const ToolResult(error: 'Resistance must be greater than 0.');
    return ToolResult(gain: 1 + rf / rg, formulaUsed: 'Av = 1 + Rf / Rg');
  }

  static ToolResult follower() => const ToolResult(gain: 1, formulaUsed: 'Av = 1');
}

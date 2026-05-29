import '../../../core/utils/tool_result.dart';

class PidCalculator {
  const PidCalculator._();

  static ToolResult openLoop({required double k, required double l, required double t}) {
    if (l <= 0) return const ToolResult(error: 'Delay time must be greater than 0.');
    return ToolResult(pid: PidValues(kp: 1.2 * t / (k * l), ki: 1.2 / (k * l), kd: 0.6 * t / k), formulaUsed: 'Ziegler-Nichols open-loop PID');
  }

  static ToolResult closedLoop({required double ku, required double pu}) {
    if (ku <= 0 || pu <= 0) return const ToolResult(error: 'Ku and Pu must be greater than 0.');
    return ToolResult(pid: PidValues(kp: 0.6 * ku, ki: 1.2 * ku / pu, kd: 0.075 * ku * pu), formulaUsed: 'Kp=0.6Ku, Ti=0.5Pu, Td=0.125Pu');
  }
}

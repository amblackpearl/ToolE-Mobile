import 'dart:math' as math;

import '../../../core/utils/tool_result.dart';

class FrequencyPeriodCalculator {
  const FrequencyPeriodCalculator._();

  static ToolResult fromFrequency(double frequencyHz) {
    if (frequencyHz <= 0) return const ToolResult(error: 'Frequency must be greater than 0.');
    return ToolResult(frequencyHz: frequencyHz, periodSeconds: 1 / frequencyHz, angularFrequency: 2 * math.pi * frequencyHz, formulaUsed: 'T = 1/f, ω = 2πf');
  }

  static ToolResult fromPeriod(double periodSeconds) {
    if (periodSeconds <= 0) return const ToolResult(error: 'Period must be greater than 0.');
    final frequencyHz = 1 / periodSeconds;
    return ToolResult(frequencyHz: frequencyHz, periodSeconds: periodSeconds, angularFrequency: 2 * math.pi * frequencyHz, formulaUsed: 'f = 1/T, ω = 2πf');
  }
}

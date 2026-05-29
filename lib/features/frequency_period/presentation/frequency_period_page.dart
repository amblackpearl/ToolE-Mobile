import '../../../core/utils/tool_result.dart';
import '../../../core/widgets/simple_calculation_page.dart';
import '../logic/frequency_period_calculator.dart';

class FrequencyPeriodPage extends SimpleCalculationPage {
  const FrequencyPeriodPage({super.key})
      : super(
          title: 'Frequency & Period',
          description: 'Calculate frequency, period, and angular frequency.',
          fields: const [SimpleField(key: 'frequency', label: 'Frequency', suffix: 'Hz'), SimpleField(key: 'period', label: 'Period', suffix: 's')],
          formula: 'f = 1/T\nω = 2πf',
          calculate: _calculate,
        );

  static ToolResult _calculate(Map<String, double?> values) => values['frequency'] != null ? FrequencyPeriodCalculator.fromFrequency(values['frequency']!) : FrequencyPeriodCalculator.fromPeriod(values['period'] ?? 0);
}

import '../../../core/utils/tool_result.dart';
import '../../../core/widgets/simple_calculation_page.dart';
import '../logic/power_calculator.dart';

class PowerCalculatorPage extends SimpleCalculationPage {
  const PowerCalculatorPage({super.key})
      : super(
          title: 'Power Calculator',
          description: 'Calculate electrical power and energy.',
          fields: const [SimpleField(key: 'voltage', label: 'Voltage', suffix: 'V'), SimpleField(key: 'current', label: 'Current', suffix: 'A'), SimpleField(key: 'power', label: 'Power', suffix: 'W'), SimpleField(key: 'hours', label: 'Time', suffix: 'h')],
          formula: 'P = V × I\nE = P × t',
          calculate: _calculate,
        );

  static ToolResult _calculate(Map<String, double?> values) => PowerCalculator.calculate(voltage: values['voltage'], current: values['current'], power: values['power'], hours: values['hours']);
}

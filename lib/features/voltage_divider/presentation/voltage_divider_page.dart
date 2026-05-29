import '../../../core/utils/tool_result.dart';
import '../../../core/widgets/simple_calculation_page.dart';
import '../logic/voltage_divider_calculator.dart';

class VoltageDividerPage extends SimpleCalculationPage {
  const VoltageDividerPage({super.key})
      : super(
          title: 'Voltage Divider',
          description: 'Solve divider output voltage from Vin, R1, and R2.',
          fields: const [SimpleField(key: 'vin', label: 'Input voltage', suffix: 'V'), SimpleField(key: 'r1', label: 'R1', suffix: 'Ω'), SimpleField(key: 'r2', label: 'R2', suffix: 'Ω')],
          formula: 'Vout = Vin × R2 / (R1 + R2)',
          calculate: _calculate,
          historyToolId: 'voltage_divider',
        );

  static ToolResult _calculate(Map<String, double?> values) => VoltageDividerCalculator.calculate(vin: values['vin'], r1: values['r1'], r2: values['r2']);
}

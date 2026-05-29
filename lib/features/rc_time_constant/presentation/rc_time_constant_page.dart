import '../../../core/utils/tool_result.dart';
import '../../../core/widgets/simple_calculation_page.dart';
import '../logic/rc_time_constant_calculator.dart';

class RcTimeConstantPage extends SimpleCalculationPage {
  const RcTimeConstantPage({super.key})
      : super(
          title: 'RC Time Constant',
          description: 'Calculate tau, 5 tau, and cutoff frequency.',
          fields: const [SimpleField(key: 'r', label: 'Resistance', suffix: 'Ω'), SimpleField(key: 'c', label: 'Capacitance', suffix: 'F')],
          formula: 'τ = RC\n5τ = 5RC\nfc = 1/(2πRC)',
          calculate: _calculate,
        );

  static ToolResult _calculate(Map<String, double?> values) => RcTimeConstantCalculator.calculate(resistanceOhms: values['r'] ?? 0, capacitanceFarads: values['c'] ?? 0);
}

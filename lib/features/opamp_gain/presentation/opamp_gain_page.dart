import '../../../core/utils/tool_result.dart';
import '../../../core/widgets/simple_calculation_page.dart';
import '../logic/opamp_gain_calculator.dart';

class OpAmpGainPage extends SimpleCalculationPage {
  const OpAmpGainPage({super.key})
      : super(
          title: 'Op-Amp Gain',
          description: 'Calculate gain for inverting and non-inverting op-amp configurations.',
          fields: const [SimpleField(key: 'rin', label: 'Input/Ground resistor', suffix: 'Ω'), SimpleField(key: 'rf', label: 'Feedback resistor', suffix: 'Ω')],
          formula: 'Inverting: Av = -Rf/Rin\nNon-inverting: Av = 1 + Rf/Rg\nFollower: Av = 1',
          calculate: _calculate,
        );

  static ToolResult _calculate(Map<String, double?> values) => OpAmpGainCalculator.nonInverting(rg: values['rin'] ?? 0, rf: values['rf'] ?? 0);
}

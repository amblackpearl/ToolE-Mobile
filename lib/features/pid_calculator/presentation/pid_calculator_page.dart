import '../../../core/utils/tool_result.dart';
import '../../../core/widgets/simple_calculation_page.dart';
import '../logic/pid_calculator.dart';

class PidCalculatorPage extends SimpleCalculationPage {
  const PidCalculatorPage({super.key})
      : super(
          title: 'Ziegler-Nichols PID',
          description: 'Estimate PID tuning values from ultimate gain and period.',
          fields: const [SimpleField(key: 'ku', label: 'Ultimate gain Ku'), SimpleField(key: 'pu', label: 'Ultimate period Pu', suffix: 's')],
          formula: 'Kp=0.6Ku\nTi=0.5Pu\nTd=0.125Pu',
          calculate: _calculate,
          historyToolId: 'pid_calculator',
        );

  static ToolResult _calculate(Map<String, double?> values) => PidCalculator.closedLoop(ku: values['ku'] ?? 0, pu: values['pu'] ?? 0);
}

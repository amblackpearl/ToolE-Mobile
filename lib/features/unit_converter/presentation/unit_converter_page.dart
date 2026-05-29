import '../../../core/utils/tool_result.dart';
import '../../../core/widgets/simple_calculation_page.dart';
import '../logic/unit_converter.dart';

class UnitConverterPage extends SimpleCalculationPage {
  const UnitConverterPage({super.key})
      : super(
          title: 'Metric Unit Converter',
          description: 'Convert common engineering units.',
          fields: const [SimpleField(key: 'value', label: 'Value')],
          formula: 'converted = value × source factor / target factor',
          calculate: _calculate,
        );

  static ToolResult _calculate(Map<String, double?> values) => UnitConverter.convert(values['value'] ?? 0, from: 'mV', to: 'V');
}

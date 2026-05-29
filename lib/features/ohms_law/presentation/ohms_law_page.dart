import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/history_repository.dart';
import '../../../core/utils/engineering_formatter.dart';
import '../../../core/utils/number_parser.dart';
import '../../../core/widgets/formula_card.dart';
import '../../../core/widgets/numeric_field.dart';
import '../../../core/widgets/result_card.dart';
import '../../../core/widgets/tool_page_scaffold.dart';
import '../logic/ohms_law_calculator.dart';
import '../models/ohms_law_result.dart';

class OhmsLawPage extends ConsumerStatefulWidget {
  const OhmsLawPage({super.key});

  @override
  ConsumerState<OhmsLawPage> createState() => _OhmsLawPageState();
}

class _OhmsLawPageState extends ConsumerState<OhmsLawPage> {
  final voltage = TextEditingController();
  final current = TextEditingController();
  final resistance = TextEditingController();
  final power = TextEditingController();
  OhmsLawResult? result;

  @override
  void dispose() {
    voltage.dispose();
    current.dispose();
    resistance.dispose();
    power.dispose();
    super.dispose();
  }

  Future<void> calculate() async {
    final next = OhmsLawCalculator.calculate(
      voltage: parseNullableDouble(voltage.text),
      current: parseNullableDouble(current.text),
      resistance: parseNullableDouble(resistance.text),
      power: parseNullableDouble(power.text),
    );
    setState(() => result = next);
    if (!next.hasError) {
      await ref.read(historyRepositoryProvider).addEntry(
            toolId: 'ohms_law',
            inputSummary: 'V=${voltage.text}, I=${current.text}, R=${resistance.text}, P=${power.text}',
            resultSummary: _formatResult(next),
          );
    }
  }

  void reset() {
    voltage.clear();
    current.clear();
    resistance.clear();
    power.clear();
    setState(() => result = null);
  }

  @override
  Widget build(BuildContext context) {
    final resultText = result == null ? null : result!.hasError ? result!.error! : _formatResult(result!);

    return ToolPageScaffold(
      title: "Ohm's Law",
      description: 'Calculate voltage, current, resistance, and power from known values.',
      children: [
        NumericField(controller: voltage, label: 'Voltage', suffix: 'V'),
        const SizedBox(height: 12),
        NumericField(controller: current, label: 'Current', suffix: 'A'),
        const SizedBox(height: 12),
        NumericField(controller: resistance, label: 'Resistance', suffix: 'Ω'),
        const SizedBox(height: 12),
        NumericField(controller: power, label: 'Power', suffix: 'W'),
        const SizedBox(height: 16),
        Row(children: [Expanded(child: FilledButton(onPressed: calculate, child: const Text('Calculate'))), const SizedBox(width: 12), OutlinedButton(onPressed: reset, child: const Text('Reset'))]),
        if (resultText != null) ResultCard(title: result!.hasError ? 'Error' : 'Result', result: resultText),
        const FormulaCard(formula: 'V = IR\nP = VI\nP = I²R\nP = V²/R'),
      ],
    );
  }

  String _formatResult(OhmsLawResult value) {
    const formatter = EngineeringFormatter();
    return [
      if (value.voltage != null) formatter.withUnit(value.voltage!, 'V'),
      if (value.current != null) formatter.withUnit(value.current!, 'A'),
      if (value.resistance != null) formatter.withUnit(value.resistance!, 'Ω'),
      if (value.power != null) formatter.withUnit(value.power!, 'W'),
    ].join('\n');
  }
}

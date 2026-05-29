import 'package:flutter/material.dart';

import '../../../core/utils/tool_result.dart';
import '../../../core/widgets/formula_card.dart';
import '../../../core/widgets/result_card.dart';
import '../../../core/widgets/tool_page_scaffold.dart';
import '../logic/resistor_color_decoder.dart';

class ResistorColorPage extends StatefulWidget {
  const ResistorColorPage({super.key});

  @override
  State<ResistorColorPage> createState() => _ResistorColorPageState();
}

class _ResistorColorPageState extends State<ResistorColorPage> {
  final bands = ['brown', 'black', 'red', 'gold'];
  ToolResult? result;

  @override
  Widget build(BuildContext context) {
    const colors = ['black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white', 'gold', 'silver'];
    return ToolPageScaffold(
      title: 'Resistor Color Code',
      description: 'Decode 4-band resistor color codes.',
      children: [
        for (var i = 0; i < 4; i++) ...[
          DropdownButtonFormField<String>(initialValue: bands[i], decoration: InputDecoration(labelText: 'Band ${i + 1}', border: const OutlineInputBorder()), items: colors.map((color) => DropdownMenuItem(value: color, child: Text(color))).toList(), onChanged: (value) => setState(() => bands[i] = value ?? bands[i])),
          const SizedBox(height: 12),
        ],
        FilledButton(onPressed: () => setState(() => result = ResistorColorDecoder.decode(bands)), child: const Text('Decode')),
        if (result != null) ResultCard(title: result!.hasError ? 'Error' : 'Result', result: result!.error ?? '${result!.ohms} Ω ±${result!.tolerancePercent}%'),
        const FormulaCard(formula: 'Resistance = significant digits × multiplier'),
      ],
    );
  }
}

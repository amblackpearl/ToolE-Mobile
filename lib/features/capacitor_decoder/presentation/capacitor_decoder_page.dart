import 'package:flutter/material.dart';

import '../../../core/utils/tool_result.dart';
import '../../../core/widgets/formula_card.dart';
import '../../../core/widgets/result_card.dart';
import '../../../core/widgets/tool_page_scaffold.dart';
import '../logic/capacitor_code_decoder.dart';

class CapacitorDecoderPage extends StatefulWidget {
  const CapacitorDecoderPage({super.key});

  @override
  State<CapacitorDecoderPage> createState() => _CapacitorDecoderPageState();
}

class _CapacitorDecoderPageState extends State<CapacitorDecoderPage> {
  final controller = TextEditingController();
  ToolResult? result;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ToolPageScaffold(
      title: 'Capacitor Code Decoder',
      description: 'Decode capacitor markings like 104K.',
      children: [
        TextField(controller: controller, decoration: const InputDecoration(labelText: 'Code', hintText: '104K', border: OutlineInputBorder())),
        const SizedBox(height: 12),
        Row(children: [Expanded(child: FilledButton(onPressed: () => setState(() => result = CapacitorCodeDecoder.decode(controller.text)), child: const Text('Decode'))), const SizedBox(width: 12), OutlinedButton(onPressed: () { controller.clear(); setState(() => result = null); }, child: const Text('Reset'))]),
        if (result != null) ResultCard(title: result!.hasError ? 'Error' : 'Result', result: result!.error ?? '${result!.nanofarads} nF\n${result!.microfarads} µF'),
        const FormulaCard(formula: 'Code = significant digits × 10^multiplier pF'),
      ],
    );
  }
}

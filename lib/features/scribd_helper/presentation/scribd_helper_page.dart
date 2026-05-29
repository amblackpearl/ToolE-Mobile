import 'package:flutter/material.dart';

import '../../../core/utils/tool_result.dart';
import '../../../core/widgets/formula_card.dart';
import '../../../core/widgets/result_card.dart';
import '../../../core/widgets/tool_page_scaffold.dart';
import '../logic/scribd_link_helper.dart';

class ScribdHelperPage extends StatefulWidget {
  const ScribdHelperPage({super.key});

  @override
  State<ScribdHelperPage> createState() => _ScribdHelperPageState();
}

class _ScribdHelperPageState extends State<ScribdHelperPage> {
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
      title: 'Scribd Link Helper',
      description: 'Validate and clean public Scribd document links. This tool does not bypass access controls.',
      children: [
        TextField(controller: controller, decoration: const InputDecoration(labelText: 'Scribd URL', border: OutlineInputBorder())),
        const SizedBox(height: 12),
        Row(children: [Expanded(child: FilledButton(onPressed: () => setState(() => result = ScribdLinkHelper.clean(controller.text)), child: const Text('Clean'))), const SizedBox(width: 12), OutlinedButton(onPressed: () { controller.clear(); setState(() => result = null); }, child: const Text('Reset'))]),
        if (result != null) ResultCard(title: result!.hasError ? 'Error' : 'Result', result: result!.error ?? result!.cleanUrl!),
        const FormulaCard(formula: 'Clean URL = https://www.scribd.com/document/<document-id>'),
      ],
    );
  }
}

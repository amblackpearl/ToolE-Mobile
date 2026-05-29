import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/solution_step.dart';

class StepSolutionView extends StatefulWidget {
  const StepSolutionView({super.key, required this.steps});

  final List<SolutionStep> steps;

  @override
  State<StepSolutionView> createState() => _StepSolutionViewState();
}

class _StepSolutionViewState extends State<StepSolutionView> {
  bool expanded = true;

  @override
  Widget build(BuildContext context) {
    if (widget.steps.isEmpty) return const SizedBox.shrink();
    final solutionText = widget.steps.map((step) => '${step.step}. ${step.title}\n${step.explanation}\n${step.expression}').join('\n\n');
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text('Step-by-step solution', style: Theme.of(context).textTheme.titleMedium)),
                TextButton(onPressed: () => setState(() => expanded = !expanded), child: Text(expanded ? 'Collapse all' : 'Expand all')),
                IconButton(onPressed: () => Clipboard.setData(ClipboardData(text: solutionText)), icon: const Icon(Icons.copy)),
              ],
            ),
            if (expanded)
              ...widget.steps.map((step) => Card(child: ListTile(title: Text('${step.step}. ${step.title}'), subtitle: Text('${step.explanation}\n${step.expression}')))),
          ],
        ),
      ),
    );
  }
}

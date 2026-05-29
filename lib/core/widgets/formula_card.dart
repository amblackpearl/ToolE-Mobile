import 'package:flutter/material.dart';

class FormulaCard extends StatelessWidget {
  const FormulaCard({super.key, required this.formula, this.explanation});

  final String formula;
  final String? explanation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Formula', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            SelectableText(formula, style: theme.textTheme.bodyLarge?.copyWith(fontFamily: 'monospace')),
            if (explanation != null) ...[
              const SizedBox(height: 8),
              Text(explanation!),
            ],
          ],
        ),
      ),
    );
  }
}

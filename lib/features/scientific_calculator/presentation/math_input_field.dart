import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

class MathInputField extends StatelessWidget {
  const MathInputField({
    super.key,
    required this.expression,
    required this.cursorOffset,
    required this.toLatex,
  });

  final String expression;
  final int cursorOffset;
  final String Function(String value) toLatex;

  @override
  Widget build(BuildContext context) {
    final safeCursor = cursorOffset.clamp(0, expression.length);
    final before = expression.substring(0, safeCursor);
    final after = expression.substring(safeCursor);
    final beforeLatex = toLatex(before);
    final afterLatex = toLatex(after);
    final combinedLatex = _joinCursorLatex(beforeLatex, afterLatex);

    return Card(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 96, minWidth: double.infinity),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Expression Input', style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 12),
                if (expression.isEmpty)
                  Text('Tap keypad to build expression', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Theme.of(context).hintColor))
                else
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Math.tex(
                      combinedLatex,
                      textStyle: Theme.of(context).textTheme.headlineSmall,
                      onErrorFallback: (_) => Text(expression, style: Theme.of(context).textTheme.headlineSmall),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _joinCursorLatex(String before, String after) {
    const cursor = r'\color{#22D3EE}{\vert}';
    if (before.isEmpty && after.isEmpty) return cursor;
    return '$before $cursor $after';
  }
}

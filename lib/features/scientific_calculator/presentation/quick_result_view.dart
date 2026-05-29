import 'package:flutter/material.dart';

import '../models/calculation_result.dart';

class QuickResultView extends StatelessWidget {
  const QuickResultView({super.key, required this.result});

  final CalculationResult? result;

  @override
  Widget build(BuildContext context) {
    if (result == null) return const SizedBox.shrink();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: result!.hasError
            ? Text(result!.error!, style: TextStyle(color: Theme.of(context).colorScheme.error))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Quick Result', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const Text('Exact'),
                  SelectableText(result!.exactResult ?? result!.decimalResult?.toString() ?? ''),
                  const SizedBox(height: 8),
                  const Text('Decimal'),
                  SelectableText(result!.decimalResult?.toString() ?? result!.exactResult ?? ''),
                ],
              ),
      ),
    );
  }
}

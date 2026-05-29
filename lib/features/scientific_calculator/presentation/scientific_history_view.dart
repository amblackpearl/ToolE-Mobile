import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/history_repository.dart';

class ScientificHistoryView extends ConsumerWidget {
  const ScientificHistoryView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(historyRepositoryProvider).entriesForTool('scientific_calculator');
    if (entries.isEmpty) {
      return const Card(child: Padding(padding: EdgeInsets.all(16), child: Text('No scientific calculator history yet.')));
    }
    return Card(
      child: Column(
        children: entries
            .map(
              (entry) => ListTile(
                title: Text(entry['inputSummary']?.toString() ?? ''),
                subtitle: Text(entry['resultSummary']?.toString() ?? ''),
              ),
            )
            .toList(),
      ),
    );
  }
}

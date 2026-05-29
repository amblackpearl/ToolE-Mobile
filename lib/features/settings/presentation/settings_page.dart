import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/history_repository.dart';
import '../../../core/storage/preferences_repository.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final precision = ref.watch(decimalPrecisionProvider);
    final angleMode = ref.watch(angleModeProvider);
    final prefs = ref.watch(preferencesRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            initialValue: themeMode,
            decoration: const InputDecoration(labelText: 'Theme', border: OutlineInputBorder()),
            items: const [
              DropdownMenuItem(value: 'system', child: Text('System')),
              DropdownMenuItem(value: 'light', child: Text('Light')),
              DropdownMenuItem(value: 'dark', child: Text('Dark')),
            ],
            onChanged: (value) async {
              if (value == null) return;
              ref.read(themeModeProvider.notifier).state = value;
              await prefs.setThemeMode(value);
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            initialValue: precision,
            decoration: const InputDecoration(labelText: 'Decimal precision', border: OutlineInputBorder()),
            items: [for (var i = 0; i <= 6; i++) DropdownMenuItem(value: i, child: Text('$i digits'))],
            onChanged: (value) async {
              if (value == null) return;
              ref.read(decimalPrecisionProvider.notifier).state = value;
              await prefs.setDecimalPrecision(value);
            },
          ),
          const SizedBox(height: 12),
          SegmentedButton<String>(
            segments: const [ButtonSegment(value: 'deg', label: Text('DEG')), ButtonSegment(value: 'rad', label: Text('RAD'))],
            selected: {angleMode},
            onSelectionChanged: (selection) async {
              final value = selection.first;
              ref.read(angleModeProvider.notifier).state = value;
              await prefs.setAngleMode(value);
            },
          ),
          const SizedBox(height: 12),
          ListTile(
            title: const Text('Clear all history'),
            trailing: const Icon(Icons.delete_outline),
            onTap: () async => ref.read(historyRepositoryProvider).clearAll(),
          ),
          const AboutListTile(applicationName: 'ToolE', applicationVersion: '1.0.0'),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/history_repository.dart';
import '../utils/engineering_formatter.dart';
import '../utils/number_parser.dart';
import '../utils/tool_result.dart';
import 'formula_card.dart';
import 'numeric_field.dart';
import 'result_card.dart';
import 'tool_page_scaffold.dart';

class SimpleCalculationPage extends ConsumerStatefulWidget {
  const SimpleCalculationPage({
    super.key,
    required this.title,
    required this.description,
    required this.fields,
    required this.formula,
    required this.calculate,
    this.historyToolId,
  });

  final String title;
  final String description;
  final List<SimpleField> fields;
  final String formula;
  final ToolResult Function(Map<String, double?> values) calculate;
  final String? historyToolId;

  @override
  ConsumerState<SimpleCalculationPage> createState() => _SimpleCalculationPageState();
}

class _SimpleCalculationPageState extends ConsumerState<SimpleCalculationPage> {
  late final Map<String, TextEditingController> controllers;
  ToolResult? result;

  @override
  void initState() {
    super.initState();
    controllers = {for (final field in widget.fields) field.key: TextEditingController()};
  }

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> calculate() async {
    final values = {for (final entry in controllers.entries) entry.key: parseNullableDouble(entry.value.text)};
    final next = widget.calculate(values);
    setState(() => result = next);
    if (widget.historyToolId != null && !next.hasError) {
      await ref.read(historyRepositoryProvider).addEntry(
            toolId: widget.historyToolId!,
            inputSummary: values.entries.map((entry) => '${entry.key}=${entry.value ?? ''}').join(', '),
            resultSummary: _format(next),
          );
    }
  }

  void reset() {
    for (final controller in controllers.values) {
      controller.clear();
    }
    setState(() => result = null);
  }

  @override
  Widget build(BuildContext context) {
    return ToolPageScaffold(
      title: widget.title,
      description: widget.description,
      children: [
        for (final field in widget.fields) ...[
          NumericField(controller: controllers[field.key]!, label: field.label, suffix: field.suffix),
          const SizedBox(height: 12),
        ],
        Row(children: [Expanded(child: FilledButton(onPressed: calculate, child: const Text('Calculate'))), const SizedBox(width: 12), OutlinedButton(onPressed: reset, child: const Text('Reset'))]),
        if (result != null) ResultCard(title: result!.hasError ? 'Error' : 'Result', result: result!.error ?? _format(result!)),
        FormulaCard(formula: widget.formula),
      ],
    );
  }

  String _format(ToolResult result) {
    const formatter = EngineeringFormatter();
    return [
      if (result.power != null) formatter.withUnit(result.power!, 'W'),
      if (result.energyWh != null) formatter.withUnit(result.energyWh!, 'Wh'),
      if (result.vout != null) formatter.withUnit(result.vout!, 'V'),
      if (result.value != null) formatter.format(result.value!),
      if (result.frequencyHz != null) formatter.withUnit(result.frequencyHz!, 'Hz'),
      if (result.periodSeconds != null) formatter.withUnit(result.periodSeconds!, 's'),
      if (result.angularFrequency != null) formatter.withUnit(result.angularFrequency!, 'rad/s'),
      if (result.gain != null) formatter.format(result.gain!),
      if (result.tauSeconds != null) formatter.withUnit(result.tauSeconds!, 's'),
      if (result.fiveTauSeconds != null) formatter.withUnit(result.fiveTauSeconds!, 's'),
      if (result.ohms != null) formatter.withUnit(result.ohms!, 'Ω'),
      if (result.nanofarads != null) formatter.withUnit(result.nanofarads!, 'nF'),
      if (result.microfarads != null) formatter.withUnit(result.microfarads!, 'µF'),
      if (result.cleanUrl != null) result.cleanUrl!,
      if (result.pid.kp != 0 || result.pid.ki != 0 || result.pid.kd != 0) 'Kp=${result.pid.kp}\nKi=${result.pid.ki}\nKd=${result.pid.kd}',
    ].join('\n');
  }
}

class SimpleField {
  const SimpleField({required this.key, required this.label, this.suffix});

  final String key;
  final String label;
  final String? suffix;
}

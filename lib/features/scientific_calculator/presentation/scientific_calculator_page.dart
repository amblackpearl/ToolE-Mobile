import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/history_repository.dart';
import '../../../core/storage/preferences_repository.dart';
import '../../../core/widgets/tool_page_scaffold.dart';
import '../logic/local_math_engine.dart';
import '../models/calculation_result.dart';
import 'calculator_keypad.dart';
import 'math_input_field.dart';
import 'quick_result_view.dart';
import 'scientific_history_view.dart';
import 'step_solution_view.dart';

class ScientificCalculatorPage extends ConsumerStatefulWidget {
  const ScientificCalculatorPage({super.key});

  @override
  ConsumerState<ScientificCalculatorPage> createState() => _ScientificCalculatorPageState();
}

class _ScientificCalculatorPageState extends ConsumerState<ScientificCalculatorPage> {
  String expression = '';
  int cursorOffset = 0;
  final engine = LocalMathEngine();
  CalculationResult? result;

  String _toEngineExpression(String value) {
    return value
        .replaceAll('√(', 'sqrt(')
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll('π', 'pi');
  }

  String _sanitizeLatex(String latex) {
    final openBrackets = <String>[];
    for (var i = 0; i < latex.length; i++) {
      final char = latex[i];
      if (char == '{') {
        openBrackets.add('}');
      } else if (char == '(') {
        openBrackets.add(')');
      } else if (char == '[') {
        openBrackets.add(']');
      } else if (char == '}' || char == ')' || char == ']') {
        if (openBrackets.isNotEmpty && openBrackets.last == char) {
          openBrackets.removeLast();
        }
      }
    }
    return latex + openBrackets.reversed.join();
  }

  String _toLatexExpression(String value) {
    if (value.isEmpty) return '';
    final latex = value
        .replaceAll('π', r'\pi')
        .replaceAll('×', r'\times ')
        .replaceAll('÷', r'\div ')
        .replaceAll('*', r'\times ')
        .replaceAll('/', r'\div ')
        .replaceAllMapped(RegExp(r'√\(([^()]*)\)'), (match) => '\\sqrt{${match.group(1)!}}')
        .replaceAll('√(', r'\sqrt{')
        .replaceAll('sin(', r'\sin(')
        .replaceAll('cos(', r'\cos(')
        .replaceAll('tan(', r'\tan(')
        .replaceAll('asin(', r'\sin^{-1}(')
        .replaceAll('acos(', r'\cos^{-1}(')
        .replaceAll('atan(', r'\tan^{-1}(')
        .replaceAll('log(', r'\log(')
        .replaceAll('ln(', r'\ln(');
    return _sanitizeLatex(latex);
  }

  void _setExpression(String value, int cursor) {
    setState(() {
      expression = value;
      cursorOffset = cursor.clamp(0, expression.length);
    });
    _updateQuickResult();
  }

  void _append(String text) {
    final next = expression.replaceRange(cursorOffset, cursorOffset, text);
    _setExpression(next, cursorOffset + text.length);
  }

  void _delete() {
    if (expression.isEmpty || cursorOffset <= 0) return;
    final next = expression.replaceRange(cursorOffset - 1, cursorOffset, '');
    _setExpression(next, cursorOffset - 1);
  }

  void _clear() {
    setState(() {
      expression = '';
      cursorOffset = 0;
      result = null;
    });
  }

  void _moveLeft() {
    if (cursorOffset <= 0) return;
    setState(() => cursorOffset -= 1);
  }

  void _moveRight() {
    if (cursorOffset >= expression.length) return;
    setState(() => cursorOffset += 1);
  }

  void _updateQuickResult() {
    final text = expression.trim();
    if (text.isEmpty) {
      if (mounted) setState(() => result = null);
      return;
    }
    if (text.contains('=')) return;
    if (_looksIncomplete(text)) return;
    final angleMode = ref.read(angleModeProvider);
    final next = engine.evaluate(_toEngineExpression(text), angleMode: angleMode);
    if (!mounted) return;
    setState(() => result = next.hasError ? null : next);
  }

  bool _looksIncomplete(String text) {
    return text.endsWith('+') ||
        text.endsWith('-') ||
        text.endsWith('*') ||
        text.endsWith('/') ||
        text.endsWith('(') ||
        text.endsWith('×') ||
        text.endsWith('÷');
  }

  Future<void> calculate() async {
    final angleMode = ref.read(angleModeProvider);
    final displayText = expression;
    final engineText = _toEngineExpression(displayText);
    final next = displayText.contains('=') ? engine.solveEquation(engineText) : engine.evaluate(engineText, angleMode: angleMode);
    setState(() => result = next);
    if (!next.hasError) {
      await ref.read(historyRepositoryProvider).addEntry(
            toolId: 'scientific_calculator',
            inputSummary: displayText,
            resultSummary: next.exactResult ?? next.decimalResult.toString(),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final angleMode = ref.watch(angleModeProvider);
    return ToolPageScaffold(
      title: 'Scientific Calculator',
      description: '',
      children: [
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'deg', label: Text('DEG')),
            ButtonSegment(value: 'rad', label: Text('RAD')),
          ],
          selected: {angleMode},
          onSelectionChanged: (selection) async {
            final value = selection.first;
            ref.read(angleModeProvider.notifier).state = value;
            await ref.read(preferencesRepositoryProvider).setAngleMode(value);
            _updateQuickResult();
          },
        ),
        const SizedBox(height: 12),
        MathInputField(
          expression: expression,
          cursorOffset: cursorOffset,
          toLatex: _toLatexExpression,
        ),
        const SizedBox(height: 12),
        QuickResultView(result: result),
        StepSolutionView(steps: result?.steps ?? const []),
        const SizedBox(height: 12),
        CalculatorKeypad(
          onInput: _append,
          onEvaluate: calculate,
          onClear: _clear,
          onDelete: _delete,
          onMoveLeft: _moveLeft,
          onMoveRight: _moveRight,
        ),
        const SizedBox(height: 12),
        const ScientificHistoryView(),
      ],
    );
  }
}

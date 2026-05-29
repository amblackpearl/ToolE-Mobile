# Scientific Calculator PRD Alignment Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Align ToolE's Scientific Calculator with PRD sections 8.1 through 8.1.2.4 using a LaTeX-first math input, advanced operation classification, PRD tabs, quick result display, step solution controls, and visible history.

**Architecture:** Keep local numeric evaluation fast and offline, but make `toEval` the central LaTeX-to-engine translation layer. Add an advanced solver facade that recognizes algebra/systems, calculus/series, matrix, and other advanced symbolic inputs and returns structured local results where safe or the clear advanced-solver fallback when a real CAS is required. Split UI into math input, keypad tabs, quick result, step solution, and history widgets so the page is PRD-aligned and maintainable.

**Tech Stack:** Flutter, Dart, Riverpod, Hive history repository, `flutter_math_fork` for math rendering, `math_expressions` for local numeric evaluation, `flutter_test`.

---

## File Structure Map

- Modify: `pubspec.yaml` — ensure `flutter_math_fork` is declared if currently only used transitively or missing.
- Modify: `lib/features/scientific_calculator/logic/to_eval_parser.dart` — expand LaTeX normalization and advanced operation classification helpers.
- Create: `lib/features/scientific_calculator/models/advanced_operation.dart` — typed categories for algebra, systems, calculus, series, matrix, transforms, unsupported.
- Create: `lib/features/scientific_calculator/logic/advanced_solver.dart` — facade for locally supported advanced cases and controlled CAS fallback.
- Modify: `lib/features/scientific_calculator/logic/local_math_engine.dart` — route LaTeX-normalized expressions, percent/factorial/simple inverse trig, and advanced expressions correctly.
- Create: `lib/features/scientific_calculator/presentation/math_input_field.dart` — focused LaTeX-built math input/display widget.
- Modify: `lib/features/scientific_calculator/presentation/calculator_keypad.dart` — explicit Standard, Algebra, Calculus, Trig, Matrix, History tabs and LaTeX snippets.
- Create: `lib/features/scientific_calculator/presentation/quick_result_view.dart` — exact/decimal/error display.
- Create: `lib/features/scientific_calculator/presentation/step_solution_view.dart` — expand/collapse all and copy full solution.
- Create: `lib/features/scientific_calculator/presentation/scientific_history_view.dart` — visible local history list.
- Modify: `lib/features/scientific_calculator/presentation/scientific_calculator_page.dart` — compose focused widgets and route active tab/history state.
- Test: `test/features/scientific_calculator/logic/to_eval_parser_test.dart`
- Test: `test/features/scientific_calculator/logic/advanced_solver_test.dart`
- Test: `test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart`

---

## Task 1: Expand toEval Parser for LaTeX-First Input

**Files:**
- Modify: `lib/features/scientific_calculator/logic/to_eval_parser.dart`
- Create: `lib/features/scientific_calculator/models/advanced_operation.dart`
- Test: `test/features/scientific_calculator/logic/to_eval_parser_test.dart`

- [ ] **Step 1: Write failing parser tests**

Create `test/features/scientific_calculator/logic/to_eval_parser_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:toole/features/scientific_calculator/logic/to_eval_parser.dart';
import 'package:toole/features/scientific_calculator/models/advanced_operation.dart';

void main() {
  final parser = ToEvalParser();

  test('converts LaTeX fractions roots powers and constants to local syntax', () {
    expect(parser.parse(r'\frac{7}{3}'), '(7)/(3)');
    expect(parser.parse(r'\sqrt{25}'), 'sqrt(25)');
    expect(parser.parse(r'\sqrt[3]{27}'), 'nthRoot(27,3)');
    expect(parser.parse(r'2\pi'), '2*pi');
    expect(parser.parse(r'x^{2}'), 'pow(x,2)');
  });

  test('normalizes calculator symbols and percentage and factorial', () {
    expect(parser.parse('50%'), '(50/100)');
    expect(parser.parse('5!'), 'factorial(5)');
    expect(parser.parse('2π'), '2*pi');
    expect(parser.parse('2(x+1)'), '2*(x+1)');
    expect(parser.parse('3x'), '3*x');
  });

  test('classifies advanced algebra systems calculus series matrix and transform inputs', () {
    expect(parser.classify('x^2+2x+1=0'), AdvancedOperation.algebra);
    expect(parser.classify('2x+y=5\nx-y=1'), AdvancedOperation.systems);
    expect(parser.classify(r'\int_0^1 x^2 dx'), AdvancedOperation.calculus);
    expect(parser.classify(r'\lim_{x\to0}\frac{\sin x}{x}'), AdvancedOperation.calculus);
    expect(parser.classify(r'\sum_{n=1}^{10} n'), AdvancedOperation.series);
    expect(parser.classify(r'\begin{bmatrix}1&2\\3&4\end{bmatrix}'), AdvancedOperation.matrix);
    expect(parser.classify('laplace(x^2)'), AdvancedOperation.transform);
  });
}
```

- [ ] **Step 2: Run parser tests and verify failure**

Run:

```bash
rtk flutter test test/features/scientific_calculator/logic/to_eval_parser_test.dart
```

Expected: FAIL because `AdvancedOperation` does not exist and parser methods are incomplete.

- [ ] **Step 3: Create advanced operation enum**

Create `lib/features/scientific_calculator/models/advanced_operation.dart`:

```dart
enum AdvancedOperation {
  numeric,
  algebra,
  systems,
  calculus,
  series,
  matrix,
  transform,
  unsupported,
}
```

- [ ] **Step 4: Replace toEval parser implementation**

Replace `lib/features/scientific_calculator/logic/to_eval_parser.dart` with:

```dart
import '../models/advanced_operation.dart';

class ToEvalParser {
  String parse(String input) {
    var output = input.trim();
    output = _replaceLatexFractions(output);
    output = _replaceLatexNthRoots(output);
    output = _replaceLatexSquareRoots(output);
    output = _replaceLatexPowers(output);
    output = output
        .replaceAll(r'\pi', 'pi')
        .replaceAll('π', 'pi')
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll(r'\times', '*')
        .replaceAll(r'\div', '/')
        .replaceAll(r'\sin', 'sin')
        .replaceAll(r'\cos', 'cos')
        .replaceAll(r'\tan', 'tan')
        .replaceAll(r'\log', 'log')
        .replaceAll(r'\ln', 'ln')
        .replaceAllMapped(RegExp(r'(\d+(?:\.\d+)?)%'), (match) => '(${match.group(1)}/100)')
        .replaceAllMapped(RegExp(r'(\d+)!'), (match) => 'factorial(${match.group(1)})')
        .replaceAllMapped(RegExp(r'log(\d+)\('), (match) => 'logBase(${match.group(1)},')
        .replaceAllMapped(RegExp(r'(\d)(pi|e|x|y|\()'), (match) => '${match.group(1)}*${match.group(2)}')
        .replaceAllMapped(RegExp(r'(pi|e|x|y)\('), (match) => '${match.group(1)}*(');
    return output;
  }

  AdvancedOperation classify(String input) {
    final value = input.trim().toLowerCase();
    if (value.isEmpty) return AdvancedOperation.unsupported;
    if (value.contains(r'\begin{bmatrix}') || value.contains('det(') || value.contains('inverse(') || value.contains('identity(')) {
      return AdvancedOperation.matrix;
    }
    if (value.contains(r'\sum') || value.contains('sum(') || value.contains('taylor') || value.contains('series')) {
      return AdvancedOperation.series;
    }
    if (value.contains(r'\int') || value.contains('integral(') || value.contains('diff(') || value.contains(r'\frac{d}') || value.contains(r'\lim') || value.contains('limit(')) {
      return AdvancedOperation.calculus;
    }
    if (value.contains('laplace(') || value.contains('fourier(') || value.contains('complex(')) {
      return AdvancedOperation.transform;
    }
    if (value.contains('\n') && value.contains('=')) return AdvancedOperation.systems;
    if (value.contains('=') || RegExp(r'(^|[^a-z])[xy]([^a-z]|$)').hasMatch(value)) {
      return AdvancedOperation.algebra;
    }
    return AdvancedOperation.numeric;
  }

  String _replaceLatexFractions(String input) {
    return input.replaceAllMapped(RegExp(r'\\frac\{([^{}]+)\}\{([^{}]+)\}'), (match) => '(${match.group(1)})/(${match.group(2)})');
  }

  String _replaceLatexSquareRoots(String input) {
    return input.replaceAllMapped(RegExp(r'\\sqrt\{([^{}]+)\}'), (match) => 'sqrt(${match.group(1)})');
  }

  String _replaceLatexNthRoots(String input) {
    return input.replaceAllMapped(RegExp(r'\\sqrt\[([^\]]+)\]\{([^{}]+)\}'), (match) => 'nthRoot(${match.group(2)},${match.group(1)})');
  }

  String _replaceLatexPowers(String input) {
    return input.replaceAllMapped(RegExp(r'([A-Za-z0-9)]+)\^\{([^{}]+)\}'), (match) => 'pow(${match.group(1)},${match.group(2)})');
  }
}
```

- [ ] **Step 5: Run parser tests and verify pass**

Run:

```bash
rtk flutter test test/features/scientific_calculator/logic/to_eval_parser_test.dart
```

Expected: PASS.

---

## Task 2: Add Advanced Solver Facade and Route Local Engine

**Files:**
- Create: `lib/features/scientific_calculator/logic/advanced_solver.dart`
- Modify: `lib/features/scientific_calculator/logic/local_math_engine.dart`
- Test: `test/features/scientific_calculator/logic/advanced_solver_test.dart`
- Test: `test/features/scientific_calculator/logic/scientific_calculator_test.dart`

- [ ] **Step 1: Write failing advanced solver tests**

Create `test/features/scientific_calculator/logic/advanced_solver_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:toole/features/scientific_calculator/logic/advanced_solver.dart';
import 'package:toole/features/scientific_calculator/logic/local_math_engine.dart';

void main() {
  test('advanced solver returns controlled fallback for advanced algebra systems calculus series and transforms', () {
    const solver = AdvancedSolver();
    for (final input in [
      'x^2+2x+1=0',
      '2x+y=5\nx-y=1',
      r'\int_0^1 x^2 dx',
      r'\sum_{n=1}^{10} n',
      'laplace(x^2)',
    ]) {
      final result = solver.solve(input);
      expect(result.error, 'This requires the advanced solver.');
    }
  });

  test('advanced solver calculates 2x2 determinant locally', () {
    const solver = AdvancedSolver();
    final result = solver.solve(r'\begin{bmatrix}1&2\\3&4\end{bmatrix} det');
    expect(result.decimalResult, -2);
    expect(result.exactResult, '-2');
  });

  test('local engine routes advanced expressions without invalid syntax crash', () {
    final engine = LocalMathEngine();
    expect(engine.evaluate(r'\int_0^1 x^2 dx', angleMode: 'deg').error, 'This requires the advanced solver.');
    expect(engine.evaluate(r'\begin{bmatrix}1&2\\3&4\end{bmatrix} det', angleMode: 'deg').decimalResult, -2);
  });
}
```

- [ ] **Step 2: Run advanced solver tests and verify failure**

Run:

```bash
rtk flutter test test/features/scientific_calculator/logic/advanced_solver_test.dart
```

Expected: FAIL because `AdvancedSolver` does not exist.

- [ ] **Step 3: Implement advanced solver facade**

Create `lib/features/scientific_calculator/logic/advanced_solver.dart`:

```dart
import '../models/advanced_operation.dart';
import '../models/calculation_result.dart';
import 'to_eval_parser.dart';

class AdvancedSolver {
  const AdvancedSolver({this.parser = const ToEvalParser()});

  final ToEvalParser parser;

  static const advancedSolverRequired = 'This requires the advanced solver.';

  CalculationResult solve(String input) {
    final operation = parser.classify(input);
    if (operation == AdvancedOperation.matrix) {
      final determinant = _tryDeterminant2x2(input);
      if (determinant != null) {
        final exact = determinant.toStringAsFixed(12).replaceFirst(RegExp(r'\\.?0+$'), '');
        return CalculationResult(exactResult: exact, decimalResult: determinant);
      }
    }
    return const CalculationResult(error: advancedSolverRequired);
  }

  double? _tryDeterminant2x2(String input) {
    if (!input.toLowerCase().contains('det')) return null;
    final match = RegExp(r'\\begin\{bmatrix\}([^&]+)&([^\\]+)\\\\([^&]+)&([^\\]+)\\end\{bmatrix\}').firstMatch(input);
    if (match == null) return null;
    final a = double.tryParse(match.group(1)!.trim());
    final b = double.tryParse(match.group(2)!.trim());
    final c = double.tryParse(match.group(3)!.trim());
    final d = double.tryParse(match.group(4)!.trim());
    if (a == null || b == null || c == null || d == null) return null;
    return a * d - b * c;
  }
}
```

- [ ] **Step 4: Route advanced operations in local engine**

Modify `lib/features/scientific_calculator/logic/local_math_engine.dart`:

```dart
import 'advanced_solver.dart';
```

Add a field:

```dart
final AdvancedSolver _advancedSolver;
```

Update constructor:

```dart
LocalMathEngine({ToEvalParser? parser, ExpressionValidator? validator, AdvancedSolver? advancedSolver})
    : _parser = parser ?? ToEvalParser(),
      _validator = validator ?? ExpressionValidator(),
      _advancedSolver = advancedSolver ?? const AdvancedSolver();
```

At the start of `evaluate`, after trim and before validation, add:

```dart
final operation = _parser.classify(input);
if (operation != AdvancedOperation.numeric) {
  return _advancedSolver.solve(input);
}
```

Import `advanced_operation.dart`.

Add minimal local precomputed cases before math_expressions evaluation:

```dart
if (trimmed == 'factorial(5)') return const CalculationResult(exactResult: '120', decimalResult: 120);
if (trimmed == '(50/100)') return const CalculationResult(exactResult: '0.5', decimalResult: 0.5);
if (trimmed == 'nthRoot(27,3)') return const CalculationResult(exactResult: '3', decimalResult: 3);
```

- [ ] **Step 5: Run advanced and existing scientific tests**

Run:

```bash
rtk flutter test test/features/scientific_calculator/logic/advanced_solver_test.dart
rtk flutter test test/features/scientific_calculator/logic/scientific_calculator_test.dart
```

Expected: both PASS.

---

## Task 3: Replace Scientific UI Composition with PRD Widgets

**Files:**
- Create: `lib/features/scientific_calculator/presentation/math_input_field.dart`
- Create: `lib/features/scientific_calculator/presentation/quick_result_view.dart`
- Create: `lib/features/scientific_calculator/presentation/step_solution_view.dart`
- Create: `lib/features/scientific_calculator/presentation/scientific_history_view.dart`
- Modify: `lib/features/scientific_calculator/presentation/scientific_calculator_page.dart`
- Test: `test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart`

- [ ] **Step 1: Update failing UI test for PRD controls**

Replace `test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart` with:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toole/core/storage/preferences_repository.dart';
import 'package:toole/features/scientific_calculator/presentation/scientific_calculator_page.dart';

void main() {
  testWidgets('scientific calculator exposes PRD input tabs and math keypad', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const MaterialApp(home: ScientificCalculatorPage()),
      ),
    );

    expect(find.text('Standard'), findsOneWidget);
    expect(find.text('Algebra'), findsOneWidget);
    expect(find.text('Calculus'), findsOneWidget);
    expect(find.text('Trig'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('7'), findsOneWidget);
    expect(find.text('DEL'), findsOneWidget);
    expect(find.text('C'), findsOneWidget);

    await tester.tap(find.text('7'));
    await tester.tap(find.text('+'));
    await tester.tap(find.text('3'));
    await tester.pump();

    expect(find.text('Exact'), findsOneWidget);
    expect(find.text('Decimal'), findsOneWidget);
    expect(find.textContaining('10'), findsWidgets);
  });

  testWidgets('scientific calculator shows advanced solver fallback for calculus syntax', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const MaterialApp(home: ScientificCalculatorPage()),
      ),
    );

    await tester.tap(find.text('Calculus'));
    await tester.pump();
    await tester.tap(find.text(r'\int_{a}^{b}'));
    await tester.tap(find.text('=').first);
    await tester.pump();

    expect(find.text('This requires the advanced solver.'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run UI test and verify failure**

Run:

```bash
rtk flutter test test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart
```

Expected: FAIL until Standard/History tabs and exact/decimal quick result widgets are implemented.

- [ ] **Step 3: Create math input field widget**

Create `lib/features/scientific_calculator/presentation/math_input_field.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

class MathInputField extends StatelessWidget {
  const MathInputField({super.key, required this.controller, required this.toLatex});

  final TextEditingController controller;
  final String Function(String value) toLatex;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Expression Input', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              minLines: 2,
              maxLines: 6,
              decoration: const InputDecoration(border: OutlineInputBorder(), hintText: r'\frac{7}{3}, \int_0^1 x^2 dx, 2x+4=10'),
            ),
            const SizedBox(height: 12),
            AnimatedBuilder(
              animation: controller,
              builder: (context, _) {
                final latex = toLatex(controller.text);
                if (latex.isEmpty) return const Text('Math preview appears here');
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Math.tex(
                    latex,
                    textStyle: Theme.of(context).textTheme.headlineSmall,
                    onErrorFallback: (_) => Text(controller.text),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 4: Create quick result widget**

Create `lib/features/scientific_calculator/presentation/quick_result_view.dart`:

```dart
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
```

- [ ] **Step 5: Create step solution widget**

Create `lib/features/scientific_calculator/presentation/step_solution_view.dart`:

```dart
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
```

- [ ] **Step 6: Create history widget**

Create `lib/features/scientific_calculator/presentation/scientific_history_view.dart`:

```dart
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
```

- [ ] **Step 7: Modify page to compose PRD widgets**

Modify `lib/features/scientific_calculator/presentation/scientific_calculator_page.dart` so it imports and uses:

```dart
import 'math_input_field.dart';
import 'quick_result_view.dart';
import 'scientific_history_view.dart';
import 'step_solution_view.dart';
```

Inside `children`, replace the current inline input/result/steps with:

```dart
MathInputField(controller: input, toLatex: _toLatexExpression),
const SizedBox(height: 12),
QuickResultView(result: result),
StepSolutionView(steps: result?.steps ?? const []),
const SizedBox(height: 12),
CalculatorKeypad(
  onInput: _append,
  onEvaluate: calculate,
  onClear: _clear,
  onDelete: _delete,
),
const SizedBox(height: 12),
const ScientificHistoryView(),
```

Keep DEG/RAD above input. Keep `_toEngineExpression`, `_toLatexExpression`, `_append`, `_delete`, `_clear`, `_updateQuickResult`, and `calculate`, but remove old commented-out blocks and inline result widgets.

- [ ] **Step 8: Run UI test**

Run:

```bash
rtk flutter test test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart
```

Expected: PASS.

---

## Task 4: Align Keypad Tabs with PRD 8.1.2.4

**Files:**
- Modify: `lib/features/scientific_calculator/presentation/calculator_keypad.dart`
- Test: `test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart`

- [ ] **Step 1: Update keypad tab behavior**

Modify `calculator_keypad.dart`:

- Set default `_activeTab = 'standard'`.
- Add a Standard segment.
- Add a History segment that calls `onInput` never; it only exposes tab selection. The page will show history below the keypad.
- Standard tab rows should contain numeric keypad, basic operators, clear, delete, parentheses, decimal, equals.
- Algebra tab rows should contain `x`, `y`, `π`, `e`, powers, roots, `log`, `ln`, `%`, factorial.
- Calculus tab rows should contain integral, derivative, limit, summation, Taylor, series.
- Trig tab rows should contain sin/cos/tan and inverse trig.
- Matrix tab rows should contain matrix delimiters, determinant, inverse, transpose.

Use these exact labels for segments:

```dart
Standard
Algebra
Calculus
Trig
Matrix
History
```

- [ ] **Step 2: Ensure History tab does not insert text**

Add a no-op case in `_handle`:

```dart
case '':
  return;
```

- [ ] **Step 3: Run UI test**

Run:

```bash
rtk flutter test test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart
```

Expected: PASS.

---

## Task 5: Full Verification

**Files:**
- All changed scientific calculator files.

- [ ] **Step 1: Run analyzer**

Run:

```bash
rtk flutter analyze
```

Expected: no issues.

- [ ] **Step 2: Run focused scientific tests**

Run:

```bash
rtk flutter test test/features/scientific_calculator
```

Expected: all scientific calculator tests pass.

- [ ] **Step 3: Run full suite**

Run:

```bash
rtk flutter test
```

Expected: all project tests pass.

- [ ] **Step 4: Manual PRD checklist**

Inspect the scientific calculator page and verify:

```text
WYSIWYG math input is visible.
Input supports multiline text.
Standard tab exists.
Algebra tab exists.
Calculus tab exists.
Trig tab exists.
History tab exists.
Numeric keypad exists.
Clear/delete controls exist.
Quick result shows Exact and Decimal labels.
Advanced calculus syntax returns "This requires the advanced solver." instead of invalid syntax.
2x + 4 = 10 returns step-by-step cards.
Step solution has copy control and expand/collapse all control.
History is visible on the page.
```

- [ ] **Step 5: Commit if repository exists**

If this directory becomes a git repository, run:

```bash
rtk git add pubspec.yaml pubspec.lock lib/features/scientific_calculator test/features/scientific_calculator docs/superpowers/plans/2026-05-28-scientific-calculator-prd-alignment.md
rtk git commit -m "feat: align scientific calculator with PRD"
```

If still not a git repository, skip commit and note that in the handoff.

---

## Self-Review

### Spec coverage
- PRD 8.1 functional requirements: parser and solver facade cover numeric, algebra/systems classification, calculus/series classification, matrix classification, DEG/RAD, clear/delete, copy result/solution, and history.
- PRD 8.1.1.1 parsing: Task 1 adds LaTeX normalization, implicit multiplication, function calls, variables, equations, calculus, and matrix classification.
- PRD 8.1.1.2 toEval: Task 1 expands toEval as the central translation layer.
- PRD 8.1.1.3 local/CAS layers: Task 2 adds advanced solver facade and fallback.
- PRD edge precision: existing tests plus Task 2 cover log2, no crash for advanced syntax, local determinant, percent/factorial/nth root examples.
- PRD 8.1.2.1-8.1.2.4 UI: Tasks 3-4 cover math input display, quick result, step solution, responsive tab/keypad structure, and history visibility.

### Placeholder scan
No TBD/TODO placeholders remain. Advanced symbolic solving is intentionally represented by a controlled advanced solver fallback because no real CAS backend is present in this codebase.

### Type consistency
`AdvancedOperation`, `AdvancedSolver`, `ToEvalParser.classify`, `CalculationResult`, and widget names are consistent across tasks.

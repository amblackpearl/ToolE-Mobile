# Scientific Calculator Direct Math Field Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the Scientific Calculator's raw LaTeX/TextField input with a rendered math-field input that supports keypad editing, delete, clear, and left/right cursor movement without exposing raw commands like `\int` to users.

**Architecture:** Keep the existing internal expression source string for parser/evaluator compatibility, but move user-facing editing into a rendered math editor widget. `ScientificCalculatorPage` owns the source string and cursor offset; `MathInputField` renders source-before-cursor + cursor + source-after-cursor as math; `CalculatorKeypad` emits insert/delete/evaluate/clear/left/right commands. This is source-offset cursor movement for now, not full structural math selection inside nested fractions/matrices.

**Tech Stack:** Flutter, Dart, Riverpod, `flutter_math_fork`, `flutter_test`, existing ToolE scientific calculator logic.

---

## File Structure Map

- Modify: `lib/features/scientific_calculator/presentation/math_input_field.dart` — remove visible `TextField`, render the active expression as math with cursor.
- Modify: `lib/features/scientific_calculator/presentation/scientific_calculator_page.dart` — replace `TextEditingController` editing with source string + cursor offset editing methods.
- Modify: `lib/features/scientific_calculator/presentation/calculator_keypad.dart` — add `←` and `→` controls and callbacks.
- Modify: `test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart` — prove raw LaTeX is not visible, rendered math field is present, and cursor left/right insertion works.

---

## Task 1: Add Tests for Direct Rendered Math Input

**Files:**
- Modify: `test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart`

- [ ] **Step 1: Add failing tests**

Append these tests to `test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart`:

```dart
testWidgets('scientific calculator input hides raw latex commands in normal editing', (tester) async {
  await tester.binding.setSurfaceSize(const Size(1200, 1200));
  addTearDown(() => tester.binding.setSurfaceSize(null));

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        historyRepositoryProvider.overrideWithValue(HistoryRepository.memory()),
      ],
      child: const MaterialApp(home: SizedBox(width: 1200, height: 1200, child: ScientificCalculatorPage())),
    ),
  );

  await tester.tap(find.text('Calculus'));
  await tester.pump();
  await tester.ensureVisible(find.text(r'\int_a^b'));
  await tester.tap(find.text(r'\int_a^b'));
  await tester.pump();

  expect(find.text('Math preview appears here'), findsNothing);
  expect(find.byType(TextField), findsNothing);
  expect(find.textContaining(r'\int_0^1'), findsNothing);
});

testWidgets('scientific calculator left and right buttons move cursor for insertion', (tester) async {
  await tester.binding.setSurfaceSize(const Size(1200, 1200));
  addTearDown(() => tester.binding.setSurfaceSize(null));

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        historyRepositoryProvider.overrideWithValue(HistoryRepository.memory()),
      ],
      child: const MaterialApp(home: SizedBox(width: 1200, height: 1200, child: ScientificCalculatorPage())),
    ),
  );

  await tester.tap(find.text('1'));
  await tester.tap(find.text('3'));
  await tester.tap(find.text('←'));
  await tester.tap(find.text('2'));
  await tester.pump();

  await tester.tap(find.text('=').first);
  await tester.pump();

  expect(find.textContaining('123'), findsWidgets);
});
```

- [ ] **Step 2: Run tests and verify failure**

Run:

```bash
rtk flutter test test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart
```

Expected: FAIL because the current `MathInputField` still exposes a `TextField`, and keypad lacks `←`/`→` buttons.

---

## Task 2: Add Left/Right Keypad Controls

**Files:**
- Modify: `lib/features/scientific_calculator/presentation/calculator_keypad.dart`

- [ ] **Step 1: Update keypad API**

Modify `CalculatorKeypad` constructor and fields:

```dart
const CalculatorKeypad({
  super.key,
  required this.onInput,
  required this.onEvaluate,
  required this.onClear,
  required this.onDelete,
  required this.onMoveLeft,
  required this.onMoveRight,
});

final VoidCallback onMoveLeft;
final VoidCallback onMoveRight;
```

- [ ] **Step 2: Add cursor keys to standard rows**

Modify `_standardRows` so the control row becomes:

```dart
[_KeyDef('C'), _KeyDef('DEL'), _KeyDef('←'), _KeyDef('→')],
[_KeyDef('('), _KeyDef(')'), _KeyDef('='), _KeyDef('+')],
```

Keep the numeric rows intact.

- [ ] **Step 3: Handle cursor keys**

Add cases to `_handle`:

```dart
case '←':
  widget.onMoveLeft();
case '→':
  widget.onMoveRight();
```

- [ ] **Step 4: Mark cursor keys as actions**

Update `isAction`:

```dart
final isAction = keyDef.value == '=' ||
    keyDef.value == 'C' ||
    keyDef.value == 'DEL' ||
    keyDef.value == '←' ||
    keyDef.value == '→';
```

- [ ] **Step 5: Run UI test and verify expected compile failure**

Run:

```bash
rtk flutter test test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart
```

Expected: FAIL because `ScientificCalculatorPage` has not yet passed `onMoveLeft` and `onMoveRight`.

---

## Task 3: Replace Text Controller Editing with Source + Cursor State

**Files:**
- Modify: `lib/features/scientific_calculator/presentation/scientific_calculator_page.dart`

- [ ] **Step 1: Replace controller fields**

Replace:

```dart
final input = TextEditingController();
```

with:

```dart
String expression = '';
int cursorOffset = 0;
```

Remove `input.addListener(...)`, `input.removeListener(...)`, and `input.dispose()` from lifecycle methods. Keep `engine` and `result`.

- [ ] **Step 2: Update append/delete/clear/move methods**

Replace `_append`, `_delete`, and `_clear`; add `_moveLeft`, `_moveRight`, and `_setExpression`:

```dart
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
```

- [ ] **Step 3: Update quick result and calculate**

Replace all `input.text` reads with `expression`:

```dart
final text = expression.trim();
```

and:

```dart
final displayText = expression;
```

- [ ] **Step 4: Update widget composition**

Replace:

```dart
MathInputField(controller: input, toLatex: _toLatexExpression),
```

with:

```dart
MathInputField(
  expression: expression,
  cursorOffset: cursorOffset,
  toLatex: _toLatexExpression,
),
```

Update `CalculatorKeypad` call:

```dart
CalculatorKeypad(
  onInput: _append,
  onEvaluate: calculate,
  onClear: _clear,
  onDelete: _delete,
  onMoveLeft: _moveLeft,
  onMoveRight: _moveRight,
),
```

- [ ] **Step 5: Run UI test and verify failure moves to MathInputField API**

Run:

```bash
rtk flutter test test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart
```

Expected: FAIL because `MathInputField` still expects a `TextEditingController`.

---

## Task 4: Render Math Input Directly with Cursor

**Files:**
- Modify: `lib/features/scientific_calculator/presentation/math_input_field.dart`

- [ ] **Step 1: Replace MathInputField API**

Replace the widget with:

```dart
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
```

- [ ] **Step 2: Run UI tests**

Run:

```bash
rtk flutter test test/features/scientific_calculator/presentation/scientific_calculator_page_test.dart
```

Expected: PASS.

---

## Task 5: Final Verification

**Files:**
- All changed scientific calculator files.

- [ ] **Step 1: Run analyzer**

Run:

```bash
rtk flutter analyze
```

Expected: no issues.

- [ ] **Step 2: Run scientific tests**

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

Expected: all tests pass.

- [ ] **Step 4: Commit if repository exists**

If this directory becomes a git repository, run:

```bash
rtk git add lib/features/scientific_calculator test/features/scientific_calculator docs/superpowers/plans/2026-05-29-scientific-calculator-direct-math-field.md
rtk git commit -m "feat: add direct scientific math input"
```

If still not a git repository, skip commit and note it in the handoff.

---

## Self-Review

### Spec coverage
- Direct math input: Tasks 3-4 remove visible raw TextField and render math directly.
- No raw commands shown: Task 1 test covers hidden `\int_0^1`; Task 4 enforces math display.
- Left/right buttons: Task 2 adds controls; Task 3 wires cursor movement; Task 1 tests insertion after cursor movement.
- Editing UX: Append, delete, clear, left, and right are source-offset based and visible through a rendered cursor.

### Placeholder scan
No TBD/TODO placeholders remain. Structural cursor movement inside nested LaTeX objects is intentionally out of scope for this pass.

### Type consistency
`MathInputField.expression`, `MathInputField.cursorOffset`, `CalculatorKeypad.onMoveLeft`, and `CalculatorKeypad.onMoveRight` are consistently named across plan steps.

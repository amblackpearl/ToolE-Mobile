import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

class CalculatorKeypad extends StatefulWidget {
  const CalculatorKeypad({
    super.key,
    required this.onInput,
    required this.onEvaluate,
    required this.onClear,
    required this.onDelete,
    required this.onMoveLeft,
    required this.onMoveRight,
  });

  final ValueChanged<String> onInput;
  final VoidCallback onEvaluate;
  final VoidCallback onClear;
  final VoidCallback onDelete;
  final VoidCallback onMoveLeft;
  final VoidCallback onMoveRight;

  @override
  State<CalculatorKeypad> createState() => _CalculatorKeypadState();
}

class _CalculatorKeypadState extends State<CalculatorKeypad> {
  String _activeTab = 'standard';

  static const _standardRows = [
    [
      _KeyDef('7'),
      _KeyDef('8'),
      _KeyDef('9'),
      _KeyDef('÷', insertText: '÷', latex: r'\div'),
    ],
    [
      _KeyDef('4'),
      _KeyDef('5'),
      _KeyDef('6'),
      _KeyDef('×', insertText: '×', latex: r'\times'),
    ],
    [_KeyDef('1'), _KeyDef('2'), _KeyDef('3'), _KeyDef('-')],
    [_KeyDef('0'), _KeyDef('.'), _KeyDef('='), _KeyDef('+')],
    [_KeyDef('C'), _KeyDef('DEL'), _KeyDef('←'), _KeyDef('→')],
    [_KeyDef('('), _KeyDef(')'), _KeyDef('='), _KeyDef('+')],
  ];

  static const _algebraRows = [
    [
      _KeyDef('x'),
      _KeyDef('y'),
      _KeyDef('π', latex: r'\pi'),
      _KeyDef('e'),
      _KeyDef('^'),
    ],
    [
      _KeyDef('√', insertText: '√(', latex: r'\sqrt{x}'),
      _KeyDef('ⁿ√', insertText: r'\sqrt[3]{', latex: r'\sqrt[n]{x}'),
      _KeyDef('log', insertText: 'log(', latex: r'\log'),
      _KeyDef('ln', insertText: 'ln(', latex: r'\ln'),
      _KeyDef('%'),
    ],
    [
      _KeyDef('!'),
      _KeyDef('abs', insertText: 'abs(', latex: r'|x|'),
      _KeyDef('=', insertText: '='),
      _KeyDef('\n', insertText: '\n'),
      _KeyDef('solve', insertText: 'solve('),
    ],
  ];

  static const _calculusRows = [
    [
      _KeyDef(r'\int_a^b', insertText: r'\int_0^1 x^2 dx'),
      _KeyDef('∫', insertText: r'\int x dx', latex: r'\int'),
      _KeyDef('d/dx', insertText: 'diff(', latex: r'\frac{d}{dx}'),
      _KeyDef('lim', insertText: r'\lim_{x\to0}', latex: r'\lim'),
      _KeyDef('∞', insertText: '∞', latex: r'\infty'),
    ],
    [
      _KeyDef('∑', insertText: r'\sum_{n=1}^{10} n', latex: r'\sum'),
      _KeyDef('Taylor', insertText: 'taylor('),
      _KeyDef('Series', insertText: 'series('),
      _KeyDef('Fourier', insertText: 'fourier('),
      _KeyDef('Laplace', insertText: 'laplace('),
    ],
  ];

  static const _trigRows = [
    [
      _KeyDef('sin', insertText: 'sin(', latex: r'\sin'),
      _KeyDef('cos', insertText: 'cos(', latex: r'\cos'),
      _KeyDef('tan', insertText: 'tan(', latex: r'\tan'),
      _KeyDef('sinh', insertText: 'sinh(', latex: r'\sinh'),
      _KeyDef('cosh', insertText: 'cosh(', latex: r'\cosh'),
    ],
    [
      _KeyDef('asin', insertText: 'asin(', latex: r'\sin^{-1}'),
      _KeyDef('acos', insertText: 'acos(', latex: r'\cos^{-1}'),
      _KeyDef('atan', insertText: 'atan(', latex: r'\tan^{-1}'),
      _KeyDef('tanh', insertText: 'tanh(', latex: r'\tanh'),
      _KeyDef('π', latex: r'\pi'),
    ],
  ];

  static const _matrixRows = [
    [
      _KeyDef('[', insertText: '['),
      _KeyDef(']', insertText: ']'),
      _KeyDef(',', insertText: ','),
      _KeyDef(';', insertText: ';'),
      _KeyDef('det', insertText: ' det', latex: r'\det'),
    ],
    [
      _KeyDef('2×2', insertText: r'\begin{bmatrix}1&2\\3&4\end{bmatrix}'),
      _KeyDef('inv', insertText: ' inverse', latex: r'A^{-1}'),
      _KeyDef('tran', insertText: '^T', latex: r'A^T'),
      _KeyDef('M1', insertText: 'M1'),
      _KeyDef('Identity', insertText: 'identity(', latex: r'\mathbf{I}'),
    ],
  ];

  void _handle(_KeyDef key) {
    switch (key.value) {
      case 'C':
        widget.onClear();
      case 'DEL':
        widget.onDelete();
      case '←':
        widget.onMoveLeft();
      case '→':
        widget.onMoveRight();
      case '=':
        widget.onEvaluate();
      case '':
        return;
      default:
        widget.onInput(key.insertText ?? key.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeTabRows = switch (_activeTab) {
      'algebra' => _algebraRows,
      'calculus' => _calculusRows,
      'trig' => _trigRows,
      'matrix' => _matrixRows,
      'history' => const <List<_KeyDef>>[],
      _ => _standardRows,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 700;
        final tabSelector = Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'standard',
                    label: Text('Standard'),
                    icon: Icon(Icons.dialpad),
                  ),
                  ButtonSegment(
                    value: 'algebra',
                    label: Text('Algebra'),
                    icon: Icon(Icons.calculate_outlined),
                  ),
                  ButtonSegment(
                    value: 'calculus',
                    label: Text('Calculus'),
                    icon: Icon(Icons.functions),
                  ),
                  ButtonSegment(
                    value: 'trig',
                    label: Text('Trig'),
                    icon: Icon(Icons.change_history),
                  ),
                  ButtonSegment(
                    value: 'matrix',
                    label: Text('Matrix'),
                    icon: Icon(Icons.grid_on),
                  ),
                  ButtonSegment(
                    value: 'history',
                    label: Text('History'),
                    icon: Icon(Icons.history),
                  ),
                ],
                selected: {_activeTab},
                onSelectionChanged: (selection) =>
                    setState(() => _activeTab = selection.first),
                showSelectedIcon: false,
              ),
            ),
          ),
        );

        final tabGrid = _buildGrid(activeTabRows);
        final standardGrid = _buildGrid(_standardRows);

        if (_activeTab == 'history') {
          return Column(
            children: [
              tabSelector,
              const Text('History is shown below the keypad.'),
            ],
          );
        }
        if (isWide && _activeTab != 'standard') {
          return Column(
            children: [
              tabSelector,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: tabGrid),
                  const SizedBox(width: 16),
                  Expanded(child: standardGrid),
                ],
              ),
            ],
          );
        }
        return Column(
          children: [
            tabSelector,
            tabGrid,
            if (_activeTab != 'standard') ...[
              const Divider(height: 24, thickness: 1),
              standardGrid,
            ],
          ],
        );
      },
    );
  }

  Widget _buildGrid(List<List<_KeyDef>> rows) {
    return Column(
      children: [
        for (final row in rows) ...[
          Row(
            children: [
              for (final key in row) ...[
                Expanded(
                  child: _KeyButton(keyDef: key, onPressed: () => _handle(key)),
                ),
                const SizedBox(width: 8),
              ],
            ]..removeLast(),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _KeyButton extends StatelessWidget {
  const _KeyButton({required this.keyDef, required this.onPressed});

  final _KeyDef keyDef;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    if (keyDef.value.trim().isEmpty) return const SizedBox(height: 48);
    final isAction =
        keyDef.value == '=' ||
        keyDef.value == 'C' ||
        keyDef.value == 'DEL' ||
        keyDef.value == '←' ||
        keyDef.value == '→';
    final isOperator =
        keyDef.value == '+' ||
        keyDef.value == '-' ||
        keyDef.value == '×' ||
        keyDef.value == '÷';
    final child = keyDef.latex == null
        ? Text(keyDef.value)
        : Math.tex(
            keyDef.latex!,
            textStyle: Theme.of(context).textTheme.titleMedium,
          );
    return SizedBox(
      height: 48,
      child: isAction
          ? FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(padding: EdgeInsets.zero),
              child: child,
            )
          : isOperator
          ? FilledButton.tonal(
              onPressed: onPressed,
              style: FilledButton.styleFrom(padding: EdgeInsets.zero),
              child: child,
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
              child: child,
            ),
    );
  }
}

class _KeyDef {
  const _KeyDef(this.value, {this.insertText, this.latex});

  final String value;
  final String? insertText;
  final String? latex;
}

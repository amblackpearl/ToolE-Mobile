import '../models/advanced_operation.dart';

class ToEvalParser {
  const ToEvalParser();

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

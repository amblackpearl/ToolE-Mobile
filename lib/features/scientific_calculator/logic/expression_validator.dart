class ExpressionValidator {
  String? validate(String input) {
    if (input.trim().isEmpty) return 'Invalid expression. Please check parentheses.';
    var balance = 0;
    for (final codeUnit in input.codeUnits) {
      if (codeUnit == 40) balance++;
      if (codeUnit == 41) balance--;
      if (balance < 0) return 'Invalid expression. Please check parentheses.';
    }
    if (balance != 0) return 'Invalid expression. Please check parentheses.';
    return null;
  }
}

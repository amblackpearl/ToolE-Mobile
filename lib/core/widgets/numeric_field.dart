import 'package:flutter/material.dart';

class NumericField extends StatelessWidget {
  const NumericField({
    super.key,
    required this.controller,
    required this.label,
    this.suffix,
    this.helperText,
  });

  final TextEditingController controller;
  final String label;
  final String? suffix;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffix,
        helperText: helperText,
        border: const OutlineInputBorder(),
      ),
    );
  }
}

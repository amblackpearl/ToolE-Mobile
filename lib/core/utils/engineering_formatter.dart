import 'package:intl/intl.dart';

class EngineeringFormatter {
  const EngineeringFormatter({this.decimalPrecision = 6});

  final int decimalPrecision;

  String format(double value) {
    if (value == 0) return '0';
    final absValue = value.abs();
    if (absValue >= 1e6 || absValue < 1e-3) {
      return value.toStringAsExponential(decimalPrecision).replaceFirst(RegExp(r'\.0+e'), 'e');
    }
    final formatter = NumberFormat()
      ..minimumFractionDigits = 0
      ..maximumFractionDigits = decimalPrecision;
    return formatter.format(value);
  }

  String withUnit(double value, String unit) => '${format(value)} $unit';
}

class OhmsLawResult {
  const OhmsLawResult({this.voltage, this.current, this.resistance, this.power, this.formulaUsed = '', this.error});

  final double? voltage;
  final double? current;
  final double? resistance;
  final double? power;
  final String formulaUsed;
  final String? error;

  bool get hasError => error != null;
}

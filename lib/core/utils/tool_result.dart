class ToolResult {
  const ToolResult({
    this.value,
    this.secondaryValue,
    this.tertiaryValue,
    this.power,
    this.energyWh,
    this.picofarads,
    this.nanofarads,
    this.microfarads,
    this.vout,
    this.ohms,
    this.tolerancePercent,
    this.periodSeconds,
    this.frequencyHz,
    this.angularFrequency,
    this.gain,
    this.tauSeconds,
    this.fiveTauSeconds,
    this.documentId,
    this.cleanUrl,
    this.pid = const PidValues(),
    this.formulaUsed = '',
    this.error,
  });

  final double? value;
  final double? secondaryValue;
  final double? tertiaryValue;
  final double? power;
  final double? energyWh;
  final double? picofarads;
  final double? nanofarads;
  final double? microfarads;
  final double? vout;
  final double? ohms;
  final double? tolerancePercent;
  final double? periodSeconds;
  final double? frequencyHz;
  final double? angularFrequency;
  final double? gain;
  final double? tauSeconds;
  final double? fiveTauSeconds;
  final String? documentId;
  final String? cleanUrl;
  final PidValues pid;
  final String formulaUsed;
  final String? error;

  bool get hasError => error != null;
}

class PidValues {
  const PidValues({this.kp = 0, this.ki = 0, this.kd = 0});

  final double kp;
  final double ki;
  final double kd;
}

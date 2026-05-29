import 'package:flutter_test/flutter_test.dart';
import 'package:toole/features/power_calculator/logic/power_calculator.dart';
import 'package:toole/features/capacitor_decoder/logic/capacitor_code_decoder.dart';
import 'package:toole/features/voltage_divider/logic/voltage_divider_calculator.dart';
import 'package:toole/features/resistor_color/logic/resistor_color_decoder.dart';
import 'package:toole/features/unit_converter/logic/unit_converter.dart';
import 'package:toole/features/frequency_period/logic/frequency_period_calculator.dart';
import 'package:toole/features/pid_calculator/logic/pid_calculator.dart';
import 'package:toole/features/opamp_gain/logic/opamp_gain_calculator.dart';
import 'package:toole/features/rc_time_constant/logic/rc_time_constant_calculator.dart';
import 'package:toole/features/scribd_helper/logic/scribd_link_helper.dart';

void main() {
  test('power calculates watts and watt hours', () {
    expect(PowerCalculator.calculate(voltage: 12, current: 2).power, 24);
    expect(PowerCalculator.calculate(power: 100, hours: 2).energyWh, 200);
  });

  test('capacitor decoder decodes markings', () {
    expect(CapacitorCodeDecoder.decode('104').nanofarads, 100);
    expect(CapacitorCodeDecoder.decode('104').microfarads, 0.1);
    expect(CapacitorCodeDecoder.decode('473').nanofarads, 47);
    expect(CapacitorCodeDecoder.decode('ABC').error, 'Invalid code. Example: 104 or 104K.');
  });

  test('voltage divider calculates output', () {
    expect(VoltageDividerCalculator.calculate(vin: 12, r1: 10000, r2: 10000).vout, 6);
  });

  test('resistor color decoder decodes 4-band resistors', () {
    expect(ResistorColorDecoder.decode(['brown', 'black', 'red', 'gold']).ohms, 1000);
    expect(ResistorColorDecoder.decode(['yellow', 'violet', 'orange', 'gold']).ohms, 47000);
    expect(ResistorColorDecoder.decode(['brown', 'black', 'red', 'gold']).tolerancePercent, 5);
  });

  test('unit converter converts engineering units', () {
    expect(UnitConverter.convert(1000, from: 'mV', to: 'V').value, 1);
    expect(UnitConverter.convert(1, from: 'kΩ', to: 'Ω').value, 1000);
    expect(UnitConverter.convert(100, from: 'nF', to: 'µF').value, 0.1);
  });

  test('frequency period converts frequency and period', () {
    expect(FrequencyPeriodCalculator.fromFrequency(1000).periodSeconds, 0.001);
    expect(FrequencyPeriodCalculator.fromPeriod(0.02).frequencyHz, 50);
    expect(FrequencyPeriodCalculator.fromFrequency(1000).angularFrequency, closeTo(6283.185307, 1e-6));
  });

  test('pid calculator handles Ziegler Nichols values', () {
    expect(PidCalculator.openLoop(k: 1, l: 0, t: 1).error, 'Delay time must be greater than 0.');
    expect(PidCalculator.closedLoop(ku: 10, pu: 2).pid.kp, 6);
  });

  test('op amp gain calculator supports common configurations', () {
    expect(OpAmpGainCalculator.inverting(rin: 1000, rf: 10000).gain, -10);
    expect(OpAmpGainCalculator.nonInverting(rg: 1000, rf: 9000).gain, 10);
    expect(OpAmpGainCalculator.follower().gain, 1);
  });

  test('rc time constant calculates tau and five tau', () {
    final result = RcTimeConstantCalculator.calculate(resistanceOhms: 10000, capacitanceFarads: 0.0001);
    expect(result.tauSeconds, 1);
    expect(result.fiveTauSeconds, 5);
  });

  test('scribd helper validates public document links only', () {
    final result = ScribdLinkHelper.clean('https://www.scribd.com/document/123456789/example');
    expect(result.documentId, '123456789');
    expect(result.cleanUrl, 'https://www.scribd.com/document/123456789');
    expect(ScribdLinkHelper.clean('https://example.com').error, 'Please enter a valid Scribd document URL.');
    expect(result.cleanUrl!.contains('unlock'), isFalse);
  });
}

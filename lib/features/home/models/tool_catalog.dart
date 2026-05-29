import 'package:flutter/material.dart';

import 'tool_item.dart';

class ToolCatalog {
  const ToolCatalog._();

  static final tools = [
    ToolItem(id: 'scientific_calculator', name: 'Scientific Calculator', description: 'Advanced math, equations, and scientific functions.', category: 'Calculation', keywords: ['math', 'log', 'sin', 'calculator'], iconCodePoint: Icons.calculate.codePoint, route: '/tool/scientific_calculator'),
    ToolItem(id: 'ohms_law', name: "Ohm's Law", description: 'Calculate voltage, current, resistance, and power.', category: 'Calculation', keywords: ['voltage', 'current', 'resistance', 'power'], iconCodePoint: Icons.bolt.codePoint, route: '/tool/ohms_law'),
    ToolItem(id: 'power_calculator', name: 'Power Calculator', description: 'Calculate electrical power and energy.', category: 'Calculation', keywords: ['watts', 'energy', 'joules'], iconCodePoint: Icons.power.codePoint, route: '/tool/power_calculator'),
    ToolItem(id: 'capacitor_decoder', name: 'Capacitor Code Decoder', description: 'Decode capacitor markings like 104K.', category: 'Component Decoder', keywords: ['capacitor', 'code', 'pf', 'nf'], iconCodePoint: Icons.memory.codePoint, route: '/tool/capacitor_decoder'),
    ToolItem(id: 'voltage_divider', name: 'Voltage Divider', description: 'Solve divider output voltage or resistor values.', category: 'Calculation', keywords: ['divider', 'vout', 'resistor'], iconCodePoint: Icons.call_split.codePoint, route: '/tool/voltage_divider'),
    ToolItem(id: 'resistor_color', name: 'Resistor Color Code', description: 'Decode 4, 5, and 6 band resistors.', category: 'Component Decoder', keywords: ['resistor', 'color', 'bands'], iconCodePoint: Icons.palette.codePoint, route: '/tool/resistor_color'),
    ToolItem(id: 'unit_converter', name: 'Metric Unit Converter', description: 'Convert engineering units.', category: 'Conversion', keywords: ['unit', 'convert', 'metric'], iconCodePoint: Icons.swap_horiz.codePoint, route: '/tool/unit_converter'),
    ToolItem(id: 'frequency_period', name: 'Frequency & Period', description: 'Calculate frequency, period, angular frequency, and wavelength.', category: 'Signal and Control', keywords: ['frequency', 'period', 'wavelength'], iconCodePoint: Icons.waves.codePoint, route: '/tool/frequency_period'),
    ToolItem(id: 'pid_calculator', name: 'Ziegler-Nichols PID', description: 'Estimate P, PI, and PID tuning values.', category: 'Signal and Control', keywords: ['pid', 'ziegler', 'nichols', 'control'], iconCodePoint: Icons.tune.codePoint, route: '/tool/pid_calculator'),
    ToolItem(id: 'opamp_gain', name: 'Op-Amp Gain', description: 'Calculate gain for common op-amp configurations.', category: 'Circuit Design', keywords: ['opamp', 'gain', 'amplifier'], iconCodePoint: Icons.show_chart.codePoint, route: '/tool/opamp_gain'),
    ToolItem(id: 'rc_time_constant', name: 'RC Time Constant', description: 'Calculate tau, settling time, and cutoff frequency.', category: 'Calculation', keywords: ['rc', 'time', 'capacitor', 'filter'], iconCodePoint: Icons.timer.codePoint, route: '/tool/rc_time_constant'),
    ToolItem(id: 'scribd_helper', name: 'Scribd Link Helper', description: 'Validate and clean public Scribd document links.', category: 'Utility', keywords: ['scribd', 'url', 'link'], iconCodePoint: Icons.link.codePoint, route: '/tool/scribd_helper'),
  ];

  static ToolItem byId(String id) => tools.firstWhere((tool) => tool.id == id);
}

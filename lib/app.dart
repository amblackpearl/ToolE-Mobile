import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/constants/app_constants.dart';
import 'core/storage/preferences_repository.dart';
import 'core/theme/app_theme.dart';
import 'features/capacitor_decoder/presentation/capacitor_decoder_page.dart';
import 'features/frequency_period/presentation/frequency_period_page.dart';
import 'features/home/presentation/home_page.dart';
import 'features/ohms_law/presentation/ohms_law_page.dart';
import 'features/opamp_gain/presentation/opamp_gain_page.dart';
import 'features/pid_calculator/presentation/pid_calculator_page.dart';
import 'features/power_calculator/presentation/power_calculator_page.dart';
import 'features/rc_time_constant/presentation/rc_time_constant_page.dart';
import 'features/resistor_color/presentation/resistor_color_page.dart';
import 'features/scientific_calculator/presentation/scientific_calculator_page.dart';
import 'features/scribd_helper/presentation/scribd_helper_page.dart';
import 'features/settings/presentation/settings_page.dart';
import 'features/unit_converter/presentation/unit_converter_page.dart';
import 'features/voltage_divider/presentation/voltage_divider_page.dart';

class ToolEApp extends ConsumerWidget {
  const ToolEApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = GoRouter(
      routes: [
        GoRoute(path: AppConstants.homeRoute, builder: (context, state) => const HomePage()),
        GoRoute(path: AppConstants.settingsRoute, builder: (context, state) => const SettingsPage()),
        GoRoute(path: '/tool/scientific_calculator', builder: (context, state) => const ScientificCalculatorPage()),
        GoRoute(path: '/tool/ohms_law', builder: (context, state) => const OhmsLawPage()),
        GoRoute(path: '/tool/power_calculator', builder: (context, state) => const PowerCalculatorPage()),
        GoRoute(path: '/tool/capacitor_decoder', builder: (context, state) => const CapacitorDecoderPage()),
        GoRoute(path: '/tool/voltage_divider', builder: (context, state) => const VoltageDividerPage()),
        GoRoute(path: '/tool/resistor_color', builder: (context, state) => const ResistorColorPage()),
        GoRoute(path: '/tool/unit_converter', builder: (context, state) => const UnitConverterPage()),
        GoRoute(path: '/tool/frequency_period', builder: (context, state) => const FrequencyPeriodPage()),
        GoRoute(path: '/tool/pid_calculator', builder: (context, state) => const PidCalculatorPage()),
        GoRoute(path: '/tool/opamp_gain', builder: (context, state) => const OpAmpGainPage()),
        GoRoute(path: '/tool/rc_time_constant', builder: (context, state) => const RcTimeConstantPage()),
        GoRoute(path: '/tool/scribd_helper', builder: (context, state) => const ScribdHelperPage()),
      ],
    );

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode(ref.watch(themeModeProvider)),
    );
  }

  ThemeMode _themeMode(String value) => switch (value) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };
}

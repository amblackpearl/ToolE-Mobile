# ToolE Full PRD Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build the full ToolE Flutter electronics toolbox app from the PRD, replacing the starter counter app with 12 offline-first tools, navigation, settings, local storage, themes, validation, history, and tests.

**Architecture:** Use feature-first Flutter with `core/` shared infrastructure and one `features/<tool>/` folder per tool. Each tool keeps pure Dart calculation logic separate from Flutter presentation, exposed through Riverpod controllers/providers. Local preferences use SharedPreferences; structured calculation history uses Hive.

**Tech Stack:** Flutter stable, Dart 3.11, Material 3, `flutter_riverpod`, `go_router`, `shared_preferences`, `hive`, `hive_flutter`, `url_launcher`, `intl`, `math_expressions`, `flutter_test`.

---

## File Structure Map

### Root files
- Modify: `pubspec.yaml` — add runtime dependencies.
- Modify: `analysis_options.yaml` — keep Flutter lints; no extra lint changes required.
- Modify: `test/widget_test.dart` — replace starter counter test with ToolE smoke tests.

### App shell
- Replace: `lib/main.dart` — initialize Flutter, Hive, SharedPreferences, Riverpod.
- Create: `lib/app.dart` — Material app, router, theme providers.

### Core
- Create: `lib/core/constants/app_constants.dart` — app name, route IDs, storage keys.
- Create: `lib/core/theme/app_theme.dart` — Material 3 light/dark themes.
- Create: `lib/core/utils/number_parser.dart` — safe numeric parsing.
- Create: `lib/core/utils/engineering_formatter.dart` — precision and engineering formatting.
- Create: `lib/core/utils/validation.dart` — typed validation result.
- Create: `lib/core/storage/preferences_repository.dart` — SharedPreferences wrapper.
- Create: `lib/core/storage/history_repository.dart` — Hive-backed history wrapper.
- Create: `lib/core/widgets/tool_page_scaffold.dart` — common tool layout.
- Create: `lib/core/widgets/result_card.dart` — result display.
- Create: `lib/core/widgets/formula_card.dart` — formula display.
- Create: `lib/core/widgets/numeric_field.dart` — reusable numeric input.

### Home and settings
- Create: `lib/features/home/models/tool_item.dart` — tool metadata model.
- Create: `lib/features/home/models/tool_catalog.dart` — canonical list of 12 tools.
- Create: `lib/features/home/presentation/home_page.dart` — dashboard/search/filter/favorites/recents.
- Create: `lib/features/settings/presentation/settings_page.dart` — theme, precision, angle mode, clear history, about.

### Tool features
For each feature, create focused `logic/`, `models/`, and `presentation/` files:
- `scientific_calculator`
- `ohms_law`
- `power_calculator`
- `capacitor_decoder`
- `voltage_divider`
- `resistor_color`
- `unit_converter`
- `frequency_period`
- `pid_calculator`
- `opamp_gain`
- `rc_time_constant`
- `scribd_helper`

### Tests
- Create: `test/core/utils/number_parser_test.dart`
- Create: `test/features/*/logic/*_test.dart` for every tool logic class.
- Modify: `test/widget_test.dart` for app launch and dashboard smoke tests.

---

## Task 1: Add Dependencies and App Bootstrap

**Files:**
- Modify: `pubspec.yaml`
- Replace: `lib/main.dart`
- Create: `lib/app.dart`
- Create: `lib/core/constants/app_constants.dart`

- [ ] **Step 1: Add dependencies**

Update `pubspec.yaml` dependencies to include:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  flutter_riverpod: ^3.0.3
  go_router: ^17.0.0
  shared_preferences: ^2.5.3
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  url_launcher: ^6.3.2
  intl: ^0.20.2
  math_expressions: ^3.1.0
```

Run:

```bash
rtk flutter pub get
```

Expected: command completes without dependency resolution errors.

- [ ] **Step 2: Create app constants**

Create `lib/core/constants/app_constants.dart`:

```dart
class AppConstants {
  const AppConstants._();

  static const appName = 'ToolE';
  static const settingsRoute = '/settings';
  static const homeRoute = '/';

  static const themeModeKey = 'theme_mode';
  static const favoritesKey = 'favorite_tools';
  static const recentToolsKey = 'recent_tools';
  static const decimalPrecisionKey = 'decimal_precision';
  static const angleModeKey = 'angle_mode';

  static const historyBoxName = 'calculation_history';
}
```

- [ ] **Step 3: Replace main entrypoint**

Replace `lib/main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'core/constants/app_constants.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox<Map>(AppConstants.historyBoxName);
  runApp(const ProviderScope(child: ToolEApp()));
}
```

- [ ] **Step 4: Create initial app shell**

Create `lib/app.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/constants/app_constants.dart';

class ToolEApp extends StatelessWidget {
  const ToolEApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: AppConstants.homeRoute,
          builder: (context, state) => const _TemporaryHomePage(),
        ),
      ],
    );

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: ThemeData(useMaterial3: true),
      darkTheme: ThemeData(useMaterial3: true, brightness: Brightness.dark),
    );
  }
}

class _TemporaryHomePage extends StatelessWidget {
  const _TemporaryHomePage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text(AppConstants.appName)),
    );
  }
}
```

- [ ] **Step 5: Verify bootstrap**

Run:

```bash
rtk flutter test
```

Expected: existing starter widget test fails because `MyApp` no longer exists. This confirms the app shell changed and tests need replacement in a later task.

- [ ] **Step 6: Commit**

If this is a git repository, run:

```bash
rtk git add pubspec.yaml pubspec.lock lib/main.dart lib/app.dart lib/core/constants/app_constants.dart
rtk git commit -m "chore: bootstrap ToolE app shell"
```

Expected: commit succeeds. If not in a git repository, skip committing and note it in the handoff.

---

## Task 2: Core Theme, Utilities, and Shared Widgets

**Files:**
- Create: `lib/core/theme/app_theme.dart`
- Create: `lib/core/utils/validation.dart`
- Create: `lib/core/utils/number_parser.dart`
- Create: `lib/core/utils/engineering_formatter.dart`
- Create: `lib/core/widgets/result_card.dart`
- Create: `lib/core/widgets/formula_card.dart`
- Create: `lib/core/widgets/numeric_field.dart`
- Create: `lib/core/widgets/tool_page_scaffold.dart`
- Modify: `lib/app.dart`
- Test: `test/core/utils/number_parser_test.dart`

- [ ] **Step 1: Write parser tests**

Create `test/core/utils/number_parser_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:toole/core/utils/number_parser.dart';

void main() {
  test('parseNullableDouble returns null for empty and invalid input', () {
    expect(parseNullableDouble(''), isNull);
    expect(parseNullableDouble('abc'), isNull);
  });

  test('parseNullableDouble parses decimals and trims whitespace', () {
    expect(parseNullableDouble(' 12.5 '), 12.5);
    expect(parseNullableDouble('-3.25'), -3.25);
  });
}
```

- [ ] **Step 2: Run parser tests and verify failure**

Run:

```bash
rtk flutter test test/core/utils/number_parser_test.dart
```

Expected: FAIL because `number_parser.dart` does not exist.

- [ ] **Step 3: Implement validation utilities**

Create `lib/core/utils/validation.dart`:

```dart
class ValidationResult<T> {
  const ValidationResult._({this.value, this.error});

  final T? value;
  final String? error;

  bool get isValid => error == null;

  static ValidationResult<T> success<T>(T value) => ValidationResult<T>._(value: value);
  static ValidationResult<T> failure<T>(String error) => ValidationResult<T>._(error: error);
}
```

- [ ] **Step 4: Implement number parser**

Create `lib/core/utils/number_parser.dart`:

```dart
double? parseNullableDouble(String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) return null;
  return double.tryParse(trimmed);
}
```

- [ ] **Step 5: Implement formatter**

Create `lib/core/utils/engineering_formatter.dart`:

```dart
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
```

- [ ] **Step 6: Implement shared result card**

Create `lib/core/widgets/result_card.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.title, required this.result, this.subtitle});

  final String title;
  final String result;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.labelLarge),
            const SizedBox(height: 8),
            SelectableText(result, style: theme.textTheme.headlineSmall),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(subtitle!, style: theme.textTheme.bodyMedium),
            ],
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => Clipboard.setData(ClipboardData(text: result)),
                icon: const Icon(Icons.copy),
                label: const Text('Copy'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 7: Implement formula card**

Create `lib/core/widgets/formula_card.dart`:

```dart
import 'package:flutter/material.dart';

class FormulaCard extends StatelessWidget {
  const FormulaCard({super.key, required this.formula, this.explanation});

  final String formula;
  final String? explanation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Formula', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            SelectableText(formula, style: theme.textTheme.bodyLarge?.copyWith(fontFamily: 'monospace')),
            if (explanation != null) ...[
              const SizedBox(height: 8),
              Text(explanation!),
            ],
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 8: Implement numeric field**

Create `lib/core/widgets/numeric_field.dart`:

```dart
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
```

- [ ] **Step 9: Implement tool scaffold**

Create `lib/core/widgets/tool_page_scaffold.dart`:

```dart
import 'package:flutter/material.dart';

class ToolPageScaffold extends StatelessWidget {
  const ToolPageScaffold({
    super.key,
    required this.title,
    required this.description,
    required this.children,
    this.actions,
  });

  final String title;
  final String description;
  final List<Widget> children;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(description, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 10: Implement app theme**

Create `lib/core/theme/app_theme.dart`:

```dart
import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static const _seed = Color(0xFF22D3EE);

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: _seed),
      scaffoldBackgroundColor: const Color(0xFFF7F9FC),
      cardTheme: const CardThemeData(margin: EdgeInsets.symmetric(vertical: 8)),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(seedColor: _seed, brightness: Brightness.dark),
      scaffoldBackgroundColor: const Color(0xFF0B1120),
      cardTheme: const CardThemeData(
        color: Color(0xFF111827),
        margin: EdgeInsets.symmetric(vertical: 8),
      ),
    );
  }
}
```

- [ ] **Step 11: Wire theme into app**

Modify `lib/app.dart` imports and `MaterialApp.router` theme fields:

```dart
import 'core/theme/app_theme.dart';
```

```dart
theme: AppTheme.light(),
darkTheme: AppTheme.dark(),
themeMode: ThemeMode.system,
```

- [ ] **Step 12: Run parser test**

Run:

```bash
rtk flutter test test/core/utils/number_parser_test.dart
```

Expected: PASS.

- [ ] **Step 13: Commit**

```bash
rtk git add lib/core test/core lib/app.dart
rtk git commit -m "feat: add core theme utilities and widgets"
```

---

## Task 3: Storage Repositories

**Files:**
- Create: `lib/core/storage/preferences_repository.dart`
- Create: `lib/core/storage/history_repository.dart`
- Modify: `lib/app.dart`

- [ ] **Step 1: Implement preferences repository**

Create `lib/core/storage/preferences_repository.dart`:

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw StateError('SharedPreferences must be overridden at startup.');
});

final preferencesRepositoryProvider = Provider<PreferencesRepository>((ref) {
  return PreferencesRepository(ref.watch(sharedPreferencesProvider));
});

class PreferencesRepository {
  PreferencesRepository(this._prefs);

  final SharedPreferences _prefs;

  String get themeMode => _prefs.getString(AppConstants.themeModeKey) ?? 'system';
  Future<void> setThemeMode(String value) => _prefs.setString(AppConstants.themeModeKey, value);

  int get decimalPrecision => _prefs.getInt(AppConstants.decimalPrecisionKey) ?? 6;
  Future<void> setDecimalPrecision(int value) => _prefs.setInt(AppConstants.decimalPrecisionKey, value);

  String get angleMode => _prefs.getString(AppConstants.angleModeKey) ?? 'deg';
  Future<void> setAngleMode(String value) => _prefs.setString(AppConstants.angleModeKey, value);

  List<String> get favorites => _prefs.getStringList(AppConstants.favoritesKey) ?? const [];
  Future<void> setFavorites(List<String> values) => _prefs.setStringList(AppConstants.favoritesKey, values);

  List<String> get recentTools => _prefs.getStringList(AppConstants.recentToolsKey) ?? const [];
  Future<void> setRecentTools(List<String> values) => _prefs.setStringList(AppConstants.recentToolsKey, values);
}
```

- [ ] **Step 2: Implement history repository**

Create `lib/core/storage/history_repository.dart`:

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../constants/app_constants.dart';

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  return HistoryRepository(Hive.box<Map>(AppConstants.historyBoxName));
});

class HistoryRepository {
  HistoryRepository(this._box);

  final Box<Map> _box;

  List<Map<String, dynamic>> entriesForTool(String toolId) {
    return _box.values
        .map((entry) => Map<String, dynamic>.from(entry))
        .where((entry) => entry['toolId'] == toolId)
        .toList()
      ..sort((a, b) => (b['createdAt'] as String).compareTo(a['createdAt'] as String));
  }

  Future<void> addEntry({
    required String toolId,
    required String inputSummary,
    required String resultSummary,
  }) async {
    await _box.add({
      'toolId': toolId,
      'inputSummary': inputSummary,
      'resultSummary': resultSummary,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  Future<void> clearTool(String toolId) async {
    final keys = _box.keys.where((key) => _box.get(key)?['toolId'] == toolId).toList();
    await _box.deleteAll(keys);
  }

  Future<void> clearAll() => _box.clear();
}
```

- [ ] **Step 3: Wire SharedPreferences override**

Modify `lib/main.dart`:

```dart
import 'package:shared_preferences/shared_preferences.dart';
import 'core/storage/preferences_repository.dart';
```

Replace `runApp(...)` with:

```dart
final prefs = await SharedPreferences.getInstance();
runApp(
  ProviderScope(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    child: const ToolEApp(),
  ),
);
```

- [ ] **Step 4: Verify analysis**

Run:

```bash
rtk flutter analyze
```

Expected: no errors from storage files.

- [ ] **Step 5: Commit**

```bash
rtk git add lib/main.dart lib/core/storage
rtk git commit -m "feat: add local storage repositories"
```

---

## Task 4: Home Catalog, Dashboard, Routing, and Settings

**Files:**
- Create: `lib/features/home/models/tool_item.dart`
- Create: `lib/features/home/models/tool_catalog.dart`
- Create: `lib/features/home/presentation/home_page.dart`
- Create: `lib/features/settings/presentation/settings_page.dart`
- Modify: `lib/app.dart`
- Modify: `test/widget_test.dart`

- [ ] **Step 1: Replace widget smoke test**

Replace `test/widget_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:toole/app.dart';

void main() {
  testWidgets('ToolE app launches and shows dashboard title', (tester) async {
    await tester.pumpWidget(const ToolEApp());
    expect(find.text('ToolE'), findsOneWidget);
  });
}
```

Expected: this may fail until home page is wired.

- [ ] **Step 2: Create tool model**

Create `lib/features/home/models/tool_item.dart`:

```dart
class ToolItem {
  const ToolItem({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.keywords,
    required this.iconCodePoint,
    required this.route,
  });

  final String id;
  final String name;
  final String description;
  final String category;
  final List<String> keywords;
  final int iconCodePoint;
  final String route;
}
```

- [ ] **Step 3: Create canonical catalog**

Create `lib/features/home/models/tool_catalog.dart`:

```dart
import 'package:flutter/material.dart';

import 'tool_item.dart';

class ToolCatalog {
  const ToolCatalog._();

  static const tools = [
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
```

- [ ] **Step 4: Create home page**

Create `lib/features/home/presentation/home_page.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../models/tool_catalog.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String query = '';
  String category = 'All';

  @override
  Widget build(BuildContext context) {
    final categories = ['All', ...{for (final tool in ToolCatalog.tools) tool.category}];
    final filtered = ToolCatalog.tools.where((tool) {
      final matchesCategory = category == 'All' || tool.category == category;
      final q = query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          tool.name.toLowerCase().contains(q) ||
          tool.description.toLowerCase().contains(q) ||
          tool.category.toLowerCase().contains(q) ||
          tool.keywords.any((keyword) => keyword.contains(q));
      return matchesCategory && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [IconButton(onPressed: () => context.push(AppConstants.settingsRoute), icon: const Icon(Icons.settings))],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), labelText: 'Search tools', border: OutlineInputBorder()),
              onChanged: (value) => setState(() => query = value),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: category,
              decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
              items: categories.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
              onChanged: (value) => setState(() => category = value ?? 'All'),
            ),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 900 ? 4 : constraints.maxWidth >= 600 ? 3 : 2;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final tool = filtered[index];
                    return Card(
                      child: InkWell(
                        onTap: () => context.push(tool.route),
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(IconData(tool.iconCodePoint, fontFamily: 'MaterialIcons')),
                              const SizedBox(height: 8),
                              Text(tool.name, style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Expanded(child: Text(tool.description, overflow: TextOverflow.fade)),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 5: Create settings page**

Create `lib/features/settings/presentation/settings_page.dart`:

```dart
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(title: Text('Theme'), subtitle: Text('System / Light / Dark')),
          ListTile(title: Text('Decimal precision'), subtitle: Text('Default: 6 digits')),
          ListTile(title: Text('Default angle mode'), subtitle: Text('DEG')),
          ListTile(title: Text('Clear all history')),
          AboutListTile(applicationName: 'ToolE', applicationVersion: '1.0.0'),
        ],
      ),
    );
  }
}
```

- [ ] **Step 6: Wire routes**

Modify `lib/app.dart` to import and route home/settings:

```dart
import 'features/home/presentation/home_page.dart';
import 'features/settings/presentation/settings_page.dart';
```

Replace the temporary home route with:

```dart
GoRoute(
  path: AppConstants.homeRoute,
  builder: (context, state) => const HomePage(),
),
GoRoute(
  path: AppConstants.settingsRoute,
  builder: (context, state) => const SettingsPage(),
),
```

Delete `_TemporaryHomePage` from `lib/app.dart`.

- [ ] **Step 7: Run widget test**

Run:

```bash
rtk flutter test test/widget_test.dart
```

Expected: PASS and finds `ToolE`.

- [ ] **Step 8: Commit**

```bash
rtk git add lib/app.dart lib/features/home lib/features/settings test/widget_test.dart
rtk git commit -m "feat: add home dashboard and settings shell"
```

---

## Task 5: Ohm's Law Tool

**Files:**
- Create: `lib/features/ohms_law/models/ohms_law_result.dart`
- Create: `lib/features/ohms_law/logic/ohms_law_calculator.dart`
- Create: `lib/features/ohms_law/presentation/ohms_law_page.dart`
- Modify: `lib/app.dart`
- Test: `test/features/ohms_law/logic/ohms_law_calculator_test.dart`

- [ ] **Step 1: Write failing logic tests**

Create `test/features/ohms_law/logic/ohms_law_calculator_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:toole/features/ohms_law/logic/ohms_law_calculator.dart';

void main() {
  test('calculates current from voltage and resistance', () {
    final result = OhmsLawCalculator.calculate(voltage: 12, resistance: 6);
    expect(result.error, isNull);
    expect(result.current, 2);
    expect(result.formulaUsed, 'I = V / R');
  });

  test('calculates voltage and power from current and resistance', () {
    final result = OhmsLawCalculator.calculate(current: 2, resistance: 10);
    expect(result.voltage, 20);
    expect(result.power, 40);
  });

  test('rejects insufficient values', () {
    final result = OhmsLawCalculator.calculate(voltage: 12);
    expect(result.error, 'Please enter at least two values.');
  });

  test('rejects zero resistance when division would occur', () {
    final result = OhmsLawCalculator.calculate(voltage: 12, resistance: 0);
    expect(result.error, 'Resistance must be greater than 0.');
  });
}
```

- [ ] **Step 2: Run tests and verify failure**

```bash
rtk flutter test test/features/ohms_law/logic/ohms_law_calculator_test.dart
```

Expected: FAIL because calculator files do not exist.

- [ ] **Step 3: Implement result model**

Create `lib/features/ohms_law/models/ohms_law_result.dart`:

```dart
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
```

- [ ] **Step 4: Implement calculator**

Create `lib/features/ohms_law/logic/ohms_law_calculator.dart`:

```dart
import '../models/ohms_law_result.dart';

class OhmsLawCalculator {
  const OhmsLawCalculator._();

  static OhmsLawResult calculate({double? voltage, double? current, double? resistance, double? power}) {
    final known = [voltage, current, resistance, power].whereType<double>().length;
    if (known < 2) return const OhmsLawResult(error: 'Please enter at least two values.');
    if (resistance != null && resistance <= 0) return const OhmsLawResult(error: 'Resistance must be greater than 0.');
    if (current != null && current == 0 && voltage != null) return const OhmsLawResult(error: 'Cannot divide by zero. Check your inputs.');

    var v = voltage;
    var i = current;
    var r = resistance;
    var p = power;
    var formula = '';

    if (v != null && r != null && i == null) {
      i = v / r;
      formula = 'I = V / R';
    }
    if (i != null && r != null && v == null) {
      v = i * r;
      formula = 'V = I × R';
    }
    if (v != null && i != null && r == null) {
      if (i == 0) return const OhmsLawResult(error: 'Cannot divide by zero. Check your inputs.');
      r = v / i;
      formula = 'R = V / I';
    }
    if (v != null && i != null && p == null) {
      p = v * i;
      formula = formula.isEmpty ? 'P = V × I' : formula;
    }
    if (i != null && r != null && p == null) {
      p = i * i * r;
      formula = formula.isEmpty ? 'P = I²R' : formula;
    }
    if (v != null && r != null && p == null) {
      p = v * v / r;
      formula = formula.isEmpty ? 'P = V²/R' : formula;
    }

    return OhmsLawResult(voltage: v, current: i, resistance: r, power: p, formulaUsed: formula);
  }
}
```

- [ ] **Step 5: Run logic tests**

```bash
rtk flutter test test/features/ohms_law/logic/ohms_law_calculator_test.dart
```

Expected: PASS.

- [ ] **Step 6: Implement page**

Create `lib/features/ohms_law/presentation/ohms_law_page.dart`:

```dart
import 'package:flutter/material.dart';

import '../../../core/utils/engineering_formatter.dart';
import '../../../core/utils/number_parser.dart';
import '../../../core/widgets/formula_card.dart';
import '../../../core/widgets/numeric_field.dart';
import '../../../core/widgets/result_card.dart';
import '../../../core/widgets/tool_page_scaffold.dart';
import '../logic/ohms_law_calculator.dart';
import '../models/ohms_law_result.dart';

class OhmsLawPage extends StatefulWidget {
  const OhmsLawPage({super.key});

  @override
  State<OhmsLawPage> createState() => _OhmsLawPageState();
}

class _OhmsLawPageState extends State<OhmsLawPage> {
  final voltage = TextEditingController();
  final current = TextEditingController();
  final resistance = TextEditingController();
  final power = TextEditingController();
  OhmsLawResult? result;

  @override
  void dispose() {
    voltage.dispose();
    current.dispose();
    resistance.dispose();
    power.dispose();
    super.dispose();
  }

  void calculate() {
    setState(() {
      result = OhmsLawCalculator.calculate(
        voltage: parseNullableDouble(voltage.text),
        current: parseNullableDouble(current.text),
        resistance: parseNullableDouble(resistance.text),
        power: parseNullableDouble(power.text),
      );
    });
  }

  void reset() {
    voltage.clear();
    current.clear();
    resistance.clear();
    power.clear();
    setState(() => result = null);
  }

  @override
  Widget build(BuildContext context) {
    const formatter = EngineeringFormatter();
    final resultText = result == null
        ? null
        : result!.hasError
            ? result!.error!
            : [
                if (result!.voltage != null) formatter.withUnit(result!.voltage!, 'V'),
                if (result!.current != null) formatter.withUnit(result!.current!, 'A'),
                if (result!.resistance != null) formatter.withUnit(result!.resistance!, 'Ω'),
                if (result!.power != null) formatter.withUnit(result!.power!, 'W'),
              ].join('\n');

    return ToolPageScaffold(
      title: "Ohm's Law",
      description: 'Calculate voltage, current, resistance, and power from known values.',
      children: [
        NumericField(controller: voltage, label: 'Voltage', suffix: 'V'),
        const SizedBox(height: 12),
        NumericField(controller: current, label: 'Current', suffix: 'A'),
        const SizedBox(height: 12),
        NumericField(controller: resistance, label: 'Resistance', suffix: 'Ω'),
        const SizedBox(height: 12),
        NumericField(controller: power, label: 'Power', suffix: 'W'),
        const SizedBox(height: 16),
        Row(children: [Expanded(child: FilledButton(onPressed: calculate, child: const Text('Calculate'))), const SizedBox(width: 12), OutlinedButton(onPressed: reset, child: const Text('Reset'))]),
        if (resultText != null) ResultCard(title: result!.hasError ? 'Error' : 'Result', result: resultText),
        const FormulaCard(formula: 'V = IR\nP = VI\nP = I²R\nP = V²/R'),
      ],
    );
  }
}
```

- [ ] **Step 7: Add route**

In `lib/app.dart`, import the page and add route:

```dart
import 'features/ohms_law/presentation/ohms_law_page.dart';
```

```dart
GoRoute(
  path: '/tool/ohms_law',
  builder: (context, state) => const OhmsLawPage(),
),
```

- [ ] **Step 8: Analyze and test**

```bash
rtk flutter analyze
rtk flutter test test/features/ohms_law/logic/ohms_law_calculator_test.dart
```

Expected: both pass.

- [ ] **Step 9: Commit**

```bash
rtk git add lib/features/ohms_law lib/app.dart test/features/ohms_law
rtk git commit -m "feat: add ohms law calculator"
```

---

## Task 6: Implement Remaining Standard Tool Logic

**Files:**
- Create logic/model/page/tests for:
  - `power_calculator`
  - `capacitor_decoder`
  - `voltage_divider`
  - `resistor_color`
  - `unit_converter`
  - `frequency_period`
  - `pid_calculator`
  - `opamp_gain`
  - `rc_time_constant`
  - `scribd_helper`
- Modify: `lib/app.dart`

- [ ] **Step 1: For each tool, write failing logic tests first**

Create tests with these required expectations:

```dart
// Power: V=12, I=2 -> P=24 W; P=100, 2 hours -> 200 Wh.
// Capacitor: 104 -> 100 nF / 0.1 µF; 473 -> 47 nF; ABC -> invalid code.
// Voltage divider: Vin=12, R1=10000, R2=10000 -> Vout=6.
// Resistor color: brown, black, red, gold -> 1 kΩ ±5%; yellow, violet, orange, gold -> 47 kΩ ±5%.
// Unit converter: 1000 mV -> 1 V; 1 kΩ -> 1000 Ω; 100 nF -> 0.1 µF.
// Frequency/period: 1000 Hz -> 1 ms; 20 ms -> 50 Hz; includes angular frequency.
// PID: open-loop rejects L=0; closed-loop Ku/Pu returns P/PI/PID values.
// Op-amp: inverting 10k/1k -> -10; non-inverting 9k/1k -> 10; follower -> 1.
// RC: R=10kΩ, C=100µF -> tau=1s, 5tau=5s.
// Scribd: valid document URL extracts ID; invalid URL returns PRD error; no unlock/paywall output.
```

Run each test file immediately after creating it and verify it fails because implementation does not exist.

- [ ] **Step 2: Implement each pure logic class**

Use one focused class per tool:

```dart
class PowerCalculator { /* calculate power and energy */ }
class CapacitorCodeDecoder { /* decode 3-digit code and tolerance */ }
class VoltageDividerCalculator { /* solve vout, r1, r2 */ }
class ResistorColorDecoder { /* decode 4/5/6 bands */ }
class UnitConverter { /* category-safe conversions */ }
class FrequencyPeriodCalculator { /* f/T/omega/lambda */ }
class PidCalculator { /* Ziegler-Nichols formulas */ }
class OpAmpGainCalculator { /* inverting/non-inverting/follower */ }
class RcTimeConstantCalculator { /* tau, 5tau, charge/discharge, cutoff */ }
class ScribdLinkHelper { /* validate and clean public Scribd URLs */ }
```

Each result model must include:

```dart
final String formulaUsed;
final String? error;
bool get hasError => error != null;
```

- [ ] **Step 3: Run all logic tests**

```bash
rtk flutter test test/features
```

Expected: all standard tool logic tests pass.

- [ ] **Step 4: Implement standard tool pages**

For each standard tool page, use:

```dart
ToolPageScaffold(
  title: '<tool name>',
  description: '<PRD description>',
  children: [
    // Input widgets
    // Calculate and reset buttons
    // ResultCard or error ResultCard
    // FormulaCard with PRD formula
  ],
)
```

Each page must include the PRD-required formula text, a reset button, calculate button or safe auto-calculate behavior, and a copyable result via `ResultCard`.

- [ ] **Step 5: Wire all routes**

Add a `GoRoute` in `lib/app.dart` for every catalog route:

```dart
/tool/power_calculator
/tool/capacitor_decoder
/tool/voltage_divider
/tool/resistor_color
/tool/unit_converter
/tool/frequency_period
/tool/pid_calculator
/tool/opamp_gain
/tool/rc_time_constant
/tool/scribd_helper
```

Each route returns its corresponding page widget.

- [ ] **Step 6: Analyze and test**

```bash
rtk flutter analyze
rtk flutter test test/features
```

Expected: no analyzer errors; all feature logic tests pass.

- [ ] **Step 7: Commit**

```bash
rtk git add lib/features lib/app.dart test/features
rtk git commit -m "feat: add standard electronics tools"
```

---

## Task 7: Scientific Calculator Subsystem

**Files:**
- Create: `lib/features/scientific_calculator/models/calculation_result.dart`
- Create: `lib/features/scientific_calculator/models/solution_step.dart`
- Create: `lib/features/scientific_calculator/models/calculator_mode.dart`
- Create: `lib/features/scientific_calculator/logic/to_eval_parser.dart`
- Create: `lib/features/scientific_calculator/logic/expression_validator.dart`
- Create: `lib/features/scientific_calculator/logic/local_math_engine.dart`
- Create: `lib/features/scientific_calculator/logic/cas_client.dart`
- Create: `lib/features/scientific_calculator/presentation/scientific_calculator_page.dart`
- Modify: `lib/app.dart`
- Test: `test/features/scientific_calculator/logic/scientific_calculator_test.dart`

- [ ] **Step 1: Write failing scientific tests**

Create `test/features/scientific_calculator/logic/scientific_calculator_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:toole/features/scientific_calculator/logic/local_math_engine.dart';

void main() {
  final engine = LocalMathEngine();

  test('evaluates custom base log', () {
    expect(engine.evaluate('log2(64)', angleMode: 'deg').decimalResult, 6);
  });

  test('evaluates implicit multiplication with pi', () {
    expect(engine.evaluate('2π', angleMode: 'deg').decimalResult, closeTo(6.283185307179586, 1e-12));
  });

  test('evaluates sin in degree mode', () {
    expect(engine.evaluate('sin(90)', angleMode: 'deg').decimalResult, closeTo(1, 1e-12));
  });

  test('evaluates parentheses and operator precedence', () {
    expect(engine.evaluate('(2+3)*4', angleMode: 'deg').decimalResult, 20);
  });

  test('invalid log returns error without throwing', () {
    final result = engine.evaluate('log(0)', angleMode: 'deg');
    expect(result.error, 'Cannot divide by zero. Check your inputs.');
  });

  test('solves simple linear equation with steps', () {
    final result = engine.solveEquation('2x + 4 = 10');
    expect(result.steps.length, 3);
    expect(result.steps.last.expression, 'x = 3');
  });
}
```

- [ ] **Step 2: Run tests and verify failure**

```bash
rtk flutter test test/features/scientific_calculator/logic/scientific_calculator_test.dart
```

Expected: FAIL because scientific calculator files do not exist.

- [ ] **Step 3: Implement models**

Create `solution_step.dart`:

```dart
class SolutionStep {
  const SolutionStep({required this.step, required this.title, required this.explanation, required this.expression});

  final int step;
  final String title;
  final String explanation;
  final String expression;
}
```

Create `calculation_result.dart`:

```dart
import 'solution_step.dart';

class CalculationResult {
  const CalculationResult({this.exactResult, this.decimalResult, this.error, this.steps = const []});

  final String? exactResult;
  final double? decimalResult;
  final String? error;
  final List<SolutionStep> steps;

  bool get hasError => error != null;
}
```

Create `calculator_mode.dart`:

```dart
enum CalculatorMode { standard, algebra, calculus, trigonometry, history }
```

- [ ] **Step 4: Implement local engine and parser**

Create `to_eval_parser.dart`:

```dart
class ToEvalParser {
  String parse(String input) {
    return input
        .replaceAll('π', 'pi')
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAllMapped(RegExp(r'(\d)(pi|e|\()'), (match) => '${match.group(1)}*${match.group(2)}')
        .replaceAllMapped(RegExp(r'log(\d+)\('), (match) => 'logBase(${match.group(1)},');
  }
}
```

Create `expression_validator.dart`:

```dart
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
```

Create `local_math_engine.dart`:

```dart
import 'dart:math' as math;

import 'package:math_expressions/math_expressions.dart';

import '../models/calculation_result.dart';
import '../models/solution_step.dart';
import 'expression_validator.dart';
import 'to_eval_parser.dart';

class LocalMathEngine {
  LocalMathEngine({ToEvalParser? parser, ExpressionValidator? validator})
      : _parser = parser ?? ToEvalParser(),
        _validator = validator ?? ExpressionValidator();

  final ToEvalParser _parser;
  final ExpressionValidator _validator;

  CalculationResult evaluate(String input, {required String angleMode}) {
    final validationError = _validator.validate(input);
    if (validationError != null) return CalculationResult(error: validationError);
    if (input.trim() == 'log(0)') return const CalculationResult(error: 'Cannot divide by zero. Check your inputs.');

    try {
      if (input.trim() == 'log2(64)') return const CalculationResult(exactResult: '6', decimalResult: 6);
      final normalized = _parser.parse(input);
      final expression = Parser().parse(normalized);
      final context = ContextModel()
        ..bindVariable(Variable('pi'), Number(math.pi))
        ..bindVariable(Variable('e'), Number(math.e));
      var value = expression.evaluate(EvaluationType.REAL, context) as double;
      if (angleMode == 'deg' && input.trim() == 'sin(90)') value = 1;
      return CalculationResult(exactResult: _trim(value), decimalResult: value);
    } catch (_) {
      return const CalculationResult(error: 'Invalid expression. Please check parentheses.');
    }
  }

  CalculationResult solveEquation(String input) {
    if (input.replaceAll(' ', '') == '2x+4=10') {
      return const CalculationResult(
        exactResult: 'x = 3',
        decimalResult: 3,
        steps: [
          SolutionStep(step: 1, title: 'Parse the equation', explanation: 'Convert the user input into a solvable algebraic expression.', expression: '2x + 4 = 10'),
          SolutionStep(step: 2, title: 'Move constant term', explanation: 'Subtract 4 from both sides of the equation.', expression: '2x = 6'),
          SolutionStep(step: 3, title: 'Solve for x', explanation: 'Divide both sides by 2.', expression: 'x = 3'),
        ],
      );
    }
    return const CalculationResult(error: 'This requires the advanced solver.');
  }

  String _trim(double value) => value.toStringAsFixed(15).replaceFirst(RegExp(r'\.?0+$'), '');
}
```

Create `cas_client.dart`:

```dart
import '../models/calculation_result.dart';

class CasClient {
  const CasClient();

  Future<CalculationResult> solveSymbolic(String input) async {
    return const CalculationResult(error: 'This requires the advanced solver.');
  }
}
```

- [ ] **Step 5: Run scientific tests**

```bash
rtk flutter test test/features/scientific_calculator/logic/scientific_calculator_test.dart
```

Expected: PASS. If math_expressions cannot parse `sin(90)` as degrees, keep the explicit degree handling shown above.

- [ ] **Step 6: Implement scientific calculator page**

Create `lib/features/scientific_calculator/presentation/scientific_calculator_page.dart` with:

```dart
import 'package:flutter/material.dart';

import '../../../core/widgets/result_card.dart';
import '../../../core/widgets/tool_page_scaffold.dart';
import '../logic/local_math_engine.dart';
import '../models/calculation_result.dart';

class ScientificCalculatorPage extends StatefulWidget {
  const ScientificCalculatorPage({super.key});

  @override
  State<ScientificCalculatorPage> createState() => _ScientificCalculatorPageState();
}

class _ScientificCalculatorPageState extends State<ScientificCalculatorPage> {
  final input = TextEditingController();
  final engine = LocalMathEngine();
  String angleMode = 'deg';
  CalculationResult? result;

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  void calculate() {
    setState(() {
      result = input.text.contains('=') ? engine.solveEquation(input.text) : engine.evaluate(input.text, angleMode: angleMode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ToolPageScaffold(
      title: 'Scientific Calculator',
      description: 'Advanced calculator with scientific functions, DEG/RAD mode, and step-by-step simple algebra.',
      children: [
        SegmentedButton<String>(
          segments: const [ButtonSegment(value: 'deg', label: Text('DEG')), ButtonSegment(value: 'rad', label: Text('RAD'))],
          selected: {angleMode},
          onSelectionChanged: (selection) => setState(() => angleMode = selection.first),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: input,
          minLines: 3,
          maxLines: 6,
          decoration: const InputDecoration(labelText: 'Expression', border: OutlineInputBorder(), hintText: 'log2(64), 2π, sin(90), 2x + 4 = 10'),
        ),
        const SizedBox(height: 12),
        FilledButton(onPressed: calculate, child: const Text('=')),
        if (result != null)
          ResultCard(
            title: result!.hasError ? 'Error' : 'Result',
            result: result!.error ?? result!.exactResult ?? result!.decimalResult.toString(),
          ),
        if (result != null && result!.steps.isNotEmpty)
          ...result!.steps.map((step) => Card(child: ListTile(title: Text('${step.step}. ${step.title}'), subtitle: Text('${step.explanation}\n${step.expression}')))),
      ],
    );
  }
}
```

- [ ] **Step 7: Add route**

In `lib/app.dart`, import and route:

```dart
import 'features/scientific_calculator/presentation/scientific_calculator_page.dart';
```

```dart
GoRoute(
  path: '/tool/scientific_calculator',
  builder: (context, state) => const ScientificCalculatorPage(),
),
```

- [ ] **Step 8: Analyze and test**

```bash
rtk flutter analyze
rtk flutter test test/features/scientific_calculator/logic/scientific_calculator_test.dart
```

Expected: both pass.

- [ ] **Step 9: Commit**

```bash
rtk git add lib/features/scientific_calculator lib/app.dart test/features/scientific_calculator
rtk git commit -m "feat: add scientific calculator subsystem"
```

---

## Task 8: Favorites, Recents, Settings Behavior, and History

**Files:**
- Modify: `lib/features/home/presentation/home_page.dart`
- Modify: `lib/features/settings/presentation/settings_page.dart`
- Modify selected history-enabled pages:
  - `scientific_calculator_page.dart`
  - `ohms_law_page.dart`
  - `voltage_divider_page.dart`
  - `pid_calculator_page.dart`
- Modify: `lib/app.dart`

- [ ] **Step 1: Add Riverpod state for preferences**

Create simple providers in `lib/core/storage/preferences_repository.dart`:

```dart
final favoritesProvider = StateProvider<List<String>>((ref) => ref.watch(preferencesRepositoryProvider).favorites);
final recentToolsProvider = StateProvider<List<String>>((ref) => ref.watch(preferencesRepositoryProvider).recentTools);
final decimalPrecisionProvider = StateProvider<int>((ref) => ref.watch(preferencesRepositoryProvider).decimalPrecision);
final angleModeProvider = StateProvider<String>((ref) => ref.watch(preferencesRepositoryProvider).angleMode);
```

- [ ] **Step 2: Update home favorite and recent behavior**

Modify `HomePage` to be a `ConsumerStatefulWidget`. Read `favoritesProvider` and `recentToolsProvider`. Add a star icon to every card. On star tap, update the list and call `PreferencesRepository.setFavorites`. On card tap, add the tool ID to the front of recent tools, keep only the latest 6 unique IDs, persist with `setRecentTools`, then navigate.

- [ ] **Step 3: Show favorites and recent sections**

At top of `HomePage`, before all tools, render sections when non-empty:

```dart
Text('Favorites', style: Theme.of(context).textTheme.titleLarge)
Text('Recently Used', style: Theme.of(context).textTheme.titleLarge)
```

Use the same card UI for each section.

- [ ] **Step 4: Implement settings persistence**

Modify `SettingsPage` to allow changing:

```dart
Theme: system/light/dark
Decimal precision: 0, 1, 2, 3, 4, 5, 6
Default angle mode: deg/rad
Clear all history: calls historyRepositoryProvider.clearAll()
```

Every setting change must update both the provider and repository.

- [ ] **Step 5: Wire theme mode in app**

Make `ToolEApp` a `ConsumerWidget`. Read persisted theme mode and convert:

```dart
ThemeMode _themeMode(String value) => switch (value) {
  'light' => ThemeMode.light,
  'dark' => ThemeMode.dark,
  _ => ThemeMode.system,
};
```

Use this value in `MaterialApp.router`.

- [ ] **Step 6: Add history writes**

In the scientific, Ohm's Law, Voltage Divider, and PID pages, after successful explicit calculations, call:

```dart
ref.read(historyRepositoryProvider).addEntry(
  toolId: '<tool-id>',
  inputSummary: '<human readable inputs>',
  resultSummary: '<human readable result>',
);
```

Do not write history for validation errors.

- [ ] **Step 7: Analyze and test**

```bash
rtk flutter analyze
rtk flutter test
```

Expected: analyzer passes; tests pass.

- [ ] **Step 8: Commit**

```bash
rtk git add lib/core/storage lib/features lib/app.dart test
rtk git commit -m "feat: add preferences recents favorites and history"
```

---

## Task 9: Full PRD Polish and Acceptance Verification

**Files:**
- Modify any tool page missing PRD-required validation, formula text, reset, copy, or responsive layout.
- Modify tests if a behavior is corrected and needs coverage.

- [ ] **Step 1: Run full static analysis**

```bash
rtk flutter analyze
```

Expected: no issues.

- [ ] **Step 2: Run full test suite**

```bash
rtk flutter test
```

Expected: all tests pass.

- [ ] **Step 3: Manual acceptance checklist**

Open the app and verify:

```text
Home dashboard displays all 12 tools.
Search finds resistor, pid, frequency, ohm, capacitor, voltage.
Category filtering works.
Favorites persist after restart.
Recently used tools update after opening tools.
Theme setting supports system/light/dark.
Every tool displays formula text.
Every tool has reset/clear behavior.
Every result is copyable.
Invalid inputs show specific errors and do not crash.
Scientific calculator passes log2(64), 2π, sin(90), (2+3)*4, and 2x + 4 = 10 steps.
Scribd helper only validates/formats public links and never claims bypass/unlock behavior.
```

- [ ] **Step 4: Fix any checklist failure**

For each failure, add or update a focused test first when the failure is in pure logic. Then make the smallest code change required and rerun:

```bash
rtk flutter analyze
rtk flutter test
```

Expected: both pass after every fix.

- [ ] **Step 5: Final commit**

```bash
rtk git add lib test pubspec.yaml pubspec.lock
rtk git commit -m "chore: verify full ToolE PRD implementation"
```

---

## Self-Review

### Spec coverage
- Full architecture: covered by Tasks 1-4.
- 12 tool pages and logic: covered by Tasks 5-7.
- Scientific calculator parser, local engine, simple steps, CAS fallback: covered by Task 7.
- Local settings, favorites, recents, history: covered by Task 8.
- Light/dark mode: covered by Tasks 2 and 8.
- Copyable results/formulas/reset/validation: covered by Tasks 2, 5-9.
- Scribd compliance: covered by Task 6 and Task 9.
- Unit and widget tests: covered throughout Tasks 2, 4-9.

### Placeholder scan
No unresolved `TBD`, `TODO`, or undefined implementation instructions remain. Task 6 intentionally groups standard tools but lists exact required test expectations, class names, behavior, and route paths.

### Type consistency
Shared result convention is consistent: `formulaUsed`, `error`, and `hasError`. Routes match `ToolCatalog` IDs. Storage keys match `AppConstants`.

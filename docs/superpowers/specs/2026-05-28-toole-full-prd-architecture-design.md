# ToolE Full PRD Architecture Design

## Context

ToolE is a Flutter mobile app for Android first, with future support for iOS, web, and desktop. The app must implement the full PRD: 12 electronics tools, offline-first calculations, local favorites and recent tools, selected calculation history, light/dark mode, settings, copyable results, clear validation, and formula display for every tool.

The current project is a fresh Flutter starter app. The implementation will replace the starter counter app with a feature-first Flutter architecture that follows the PRD folder structure.

## Goals

- Implement the full ToolE PRD in one coherent architecture.
- Keep calculation logic pure Dart, isolated from Flutter UI, and unit-testable.
- Support offline operation for all calculation tools.
- Use local storage for preferences, favorites, recent tools, and required histories.
- Provide responsive Material 3 UI with the PRD's professional engineering visual style.
- Treat the Scribd Link Helper strictly as a public URL validator/formatter, with no paywall bypass behavior.

## Architecture Choice

Use a feature-first Flutter architecture with Riverpod, go_router, SharedPreferences, Hive, url_launcher, intl, and math_expressions where useful.

This approach is preferred because it matches the PRD's required folder structure, keeps each tool independently understandable, and makes calculator logic easy to test without widget dependencies.

## Project Structure

```text
lib/
  main.dart
  app.dart
  core/
    constants/
    theme/
    utils/
    widgets/
    storage/
  features/
    home/
      presentation/
      models/
    scientific_calculator/
      presentation/
      logic/
      models/
    ohms_law/
      presentation/
      logic/
      models/
    power_calculator/
      presentation/
      logic/
      models/
    capacitor_decoder/
      presentation/
      logic/
      models/
    voltage_divider/
      presentation/
      logic/
      models/
    resistor_color/
      presentation/
      logic/
      models/
    unit_converter/
      presentation/
      logic/
      models/
    frequency_period/
      presentation/
      logic/
      models/
    pid_calculator/
      presentation/
      logic/
      models/
    opamp_gain/
      presentation/
      logic/
      models/
    rc_time_constant/
      presentation/
      logic/
      models/
    scribd_helper/
      presentation/
      logic/
      models/
    settings/
      presentation/
```

## App Shell and Navigation

`main.dart` initializes Flutter bindings, local storage, and Riverpod. `app.dart` exposes `ToolEApp`, using `MaterialApp.router` and `go_router`.

Navigation remains one level deep:

```text
Home Dashboard -> Tool Page -> Back
Home Dashboard -> Settings -> Back
```

Routes use stable tool IDs so the home dashboard, recent tools, favorites, and deep links can refer to the same metadata.

## Core Layer

### Theme

`core/theme/` defines Material 3 light and dark themes. The dark theme uses the PRD's technical background `#0B1120`, dark cards around `#111827`, and electric blue/cyan accents. Formula/result text uses monospace styling where appropriate.

### Storage

`core/storage/` separates simple preferences from structured history:

- SharedPreferences: theme mode, favorites, recent tools, decimal precision, default angle mode.
- Hive: calculation history for Scientific Calculator, Ohm's Law, Voltage Divider, and PID Calculator.

Storage APIs are wrapped behind small repository classes so widgets do not access persistence directly.

### Shared Widgets

`core/widgets/` provides common UI building blocks:

- Tool page scaffold with title, description, back button, and favorite action.
- Responsive tool card grid.
- Numeric input field with validation display.
- Unit selector.
- Result card.
- Formula card with optional learn section.
- Copy button.
- Reset/calculate button row.
- History list widgets for tools that require history.

### Utilities

`core/utils/` contains reusable pure helpers:

- Safe double parsing.
- Engineering notation and decimal precision formatting.
- Unit scale conversion helpers.
- Validation result types.
- Clipboard/result formatting helpers.

## Feature Layer

Each tool feature owns its presentation, logic, and models. Calculation logic does not import Flutter widgets. The UI collects text input, a Riverpod controller validates it, and pure logic returns typed result models.

Standard feature flow:

```text
Widget input -> Riverpod controller -> validator -> pure calculator -> result/error state -> UI
```

History-enabled tools persist successful calculations after explicit calculation. Auto-calculated quick previews do not spam history.

## Home Dashboard

The home feature owns the canonical list of all 12 tools, including ID, name, category, description, keywords, icon, and route.

Home supports:

- Responsive grid cards.
- Search by name, formula keyword, component type, or category.
- Category filtering.
- Favorites persisted in SharedPreferences.
- Recently used tools persisted in SharedPreferences.
- Theme toggle in the top bar.

Favorites and recents are derived by combining persisted IDs with the canonical tool list.

## Tool Logic Boundaries

Each non-scientific calculator is a small pure Dart service/class:

- Ohm's Law: solve missing V, I, R, P from valid knowns.
- Power: calculate power and optional energy.
- Capacitor decoder: parse 3-digit code plus optional tolerance.
- Voltage divider: solve Vout, R1, or R2 and report current/total resistance/power where applicable.
- Resistor color: decode 4-, 5-, and 6-band values and min/max ranges.
- Unit converter: convert only within compatible categories.
- Frequency/period: calculate frequency, period, angular frequency, optional wavelength.
- PID: open-loop and closed-loop Ziegler-Nichols outputs, plus Ki/Kd.
- Op-amp gain: inverting, non-inverting, and follower calculations.
- RC time constant: tau, 5 tau, charge/discharge voltage, cutoff frequency.
- Scribd helper: validate public Scribd URLs, extract document ID, generate clean URL, copy/open link.

Every tool returns a result model that includes the formula used so UI can consistently display it.

## Scientific Calculator Subsystem

The scientific calculator is isolated because it is the most complex feature.

Recommended internal files:

```text
scientific_calculator/
  presentation/
    calculator_page.dart
    calculator_keypad.dart
    math_input_area.dart
    quick_result_view.dart
    step_solution_view.dart
    history_view.dart
  logic/
    calculator_controller.dart
    to_eval_parser.dart
    local_math_engine.dart
    cas_client.dart
    expression_validator.dart
    precision_formatter.dart
  models/
    calculation_result.dart
    solution_step.dart
    calculation_history_item.dart
    calculator_mode.dart
```

The local engine handles offline numeric expressions: arithmetic, parentheses, constants, implicit multiplication, powers, roots, trig, inverse trig, logs including `log2(64)`, factorial, percentage, and DEG/RAD mode.

`to_eval_parser.dart` translates user-friendly and LaTeX-like notation into evaluator-safe syntax before execution. `expression_validator.dart` catches empty input, invalid syntax, unclosed parentheses, unsupported symbols, division by zero where detectable, invalid logarithms, and unsupported symbolic operations.

For symbolic algebra/calculus beyond local capability, `cas_client.dart` is an interface. Until an actual backend is configured, it returns the PRD-approved message: "This requires the advanced solver." The required simple step-by-step equation `2x + 4 = 10` will be implemented locally so the acceptance test can pass.

## Error Handling

Errors are represented as typed validation/result failures rather than thrown exceptions from UI flows. Invalid user input displays specific messages from the PRD, including:

- "Please enter at least two values."
- "Resistance must be greater than 0."
- "Cannot divide by zero. Check your inputs."
- "Invalid code. Example: 104 or 104K."
- "Vout cannot exceed Vin in a passive divider."
- "Please enter a valid Scribd document URL."
- "This requires the advanced solver."

Unexpected internal errors should be caught at controller boundaries and displayed as safe, non-crashing errors.

## Testing Strategy

Unit tests cover pure logic first:

- Ohm's Law.
- Voltage Divider.
- Resistor Color Code.
- RC Time Constant.
- Capacitor Code.
- Unit Converter.
- Frequency/Period.
- PID.
- Op-Amp Gain.
- Power.
- Scribd URL validation.
- Scientific parser and local engine cases, including `log2(64)`, `2π`, `sin(90)` in DEG, `(2+3)*4`, and invalid `log(0)`.

Widget tests cover:

- App launch.
- Home dashboard renders all tools.
- Search/filter basics.
- Favorite toggle behavior.
- Representative tool page calculation and error display.

## Implementation Notes

- Add dependencies explicitly in `pubspec.yaml` before using them.
- Replace the starter counter app rather than adapting it.
- Keep tool-specific state local to feature controllers.
- Prefer explicit result models over loosely typed maps.
- Do not add cloud sync, login, analytics, ads, PDF export, graph plotting, SPICE, or paywall bypass behavior.

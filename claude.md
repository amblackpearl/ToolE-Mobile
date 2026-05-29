# Prompt Requirements Document (PRD)

## ToolE – Flutter Electronics Engineering App

### Project Type
Flutter mobile application (Android first, with iOS/web/desktop as future targets).

### Primary Goal
Build a complete, offline-first electronics engineering toolbox containing 12 distinct tools. The app must be fast, accurate, professional, and suitable for students, technicians, hobbyists, and professional engineers.

### Core Non-Negotiable Requirements
- All calculation tools must work **completely offline**.
- Input validation and error handling must never crash the app.
- Light and dark mode must be fully supported.
- Every tool must display the formula used.
- Results must be copyable.
- The UI must be responsive (small phones to tablets).

---

## App Structure & Navigation

### Home Dashboard
- Display all 12 tools in a responsive grid (cards).
- Each card shows: icon, tool name, short description.
- Features:
  - Search by tool name or keyword.
  - Favorites section (tools marked as favorite appear at top or in a dedicated section).
  - Recently used tools list.
  - Category filtering (suggested categories: Calculation, Component Decoder, Signal and Control, Circuit Design, Conversion, Utility).
- Top bar includes theme toggle (light/dark).

### Navigation Pattern
- Home → Tool page → Back to home.
- No deep nesting beyond one level.
- Use `go_router` or similar for simple routing.

---

## Tool-by-Tool Requirements

### 1. Scientific Calculator & Advanced Math Solver

**This is the most complex tool. Implement with extreme care.**

#### Core Capabilities
- Basic arithmetic + parentheses + decimal numbers.
- Scientific functions: sin, cos, tan, asin, acos, atan, log10, ln, log2(base), sqrt, nth root, power, factorial, percentage.
- Constants: π, e.
- Degree/radian toggle (affects trig functions).
- Algebra: solve single-variable equations, multivariable expressions, multiline equation systems.
- Calculus: definite/indefinite integral, derivative, limit, series expansion, Taylor series, Fourier series (if backend CAS available).
- Matrix input and calculation (optional but recommended).

#### The `toEval` Layer (Critical)
Implement a translation layer that converts user-friendly mathematical input (including LaTeX-like notation) into machine-evaluable expressions. It must handle:
- Fractions → division.
- Square roots → `sqrt()`.
- nth roots → `nthRoot()`.
- Exponents → `pow()`.
- Logs with custom base.
- Integrals, derivatives, limits → CAS-compatible commands.
- Multiline equations → structured arrays.

#### Local Engine + Optional CAS Backend
- Local engine handles real-time simple calculations.
- For symbolic operations (algebra solving, calculus, steps), call a backend CAS (or implement locally if feasible). If backend is unavailable, show a clear message: *"This requires the advanced solver."*

#### Step-by-Step Solutions
When user presses `=`, return an array of steps. Each step must include:
- Step number.
- Title.
- Explanation (text).
- Mathematical expression (before/after).

Example:
```json
{
  "step": 1,
  "title": "Move constant term",
  "explanation": "Subtract 4 from both sides",
  "expression": "2x = 6"
}
```

#### UI & Layout
- **Portrait mode**: Standard calculator layout with numeric pad, basic ops, tabs/bottom sheet for advanced modes (Algebra, Calculus, Trig, History).
- **Landscape mode**: Scientific layout with function keys, constants, and history panel visible.
- Input display: Scrolling WYSIWYG area that visually formats fractions, exponents, roots, matrices.
- Quick result area below input (real-time updates).
- Expandable step-by-step view after calculation.

#### History (Local Storage)
Store for each calculation:
- Original input.
- Exact result.
- Decimal approximation.
- Step-by-step solution (if any).
- Timestamp.
Allow: reuse, copy, delete single, clear all.

#### Validation & Error Messages
Must catch and clearly report:
- Empty input, unclosed parentheses.
- Division by zero, log base ≤0 or =1.
- Invalid matrix dimensions.
- Unsupported symbolic operation.

#### Acceptance Tests for Calculator
- `log2(64)` → `6`
- `2π` → `6.283185307179586`
- `sin(90)` in degree mode → `1`
- `(2+3)*4` → `20`
- Step-by-step for `2x + 4 = 10` returns 3 steps.
- Invalid `log(0)` → error message, no crash.

---

### 2. Ohm’s Law Calculator
- Calculate missing variable (V, I, R, P) from at least two knowns.
- Show all three formulas: V=IR, P=VI, P=I²R, P=V²/R.
- Unit-aware output (e.g., "2 A", "12 V").
- Validation: Cannot have all fields empty; resistance >0; no division by zero.

---

### 3. Power Calculator
- P = V×I, P = I²×R, P = V²/R.
- Energy calculation: E = P × t, with time unit selector (seconds, minutes, hours).
- Output: Power in watts, Energy in joules and watt-hours.

---

### 4. Capacitor Code Decoder
- Input: 3-digit code (e.g., "104") + optional tolerance letter (e.g., "104K").
- Output: capacitance in pF, nF, µF; tolerance if provided.
- Example: "104" → 100 nF / 0.1 µF.
- Invalid codes → error.

---

### 5. Voltage Divider Calculator
- Primary: Vout = Vin × R2 / (R1 + R2).
- Also solve for R1 or R2 given Vin, Vout, and the other resistor.
- Output: Vout, divider current, total resistance, optional power dissipation.
- Validation: Vin > 0, R1,R2 > 0, Vout cannot exceed Vin (passive divider).

---

### 6. Resistor Color Code Decoder
- Support 4, 5, and 6 bands.
- Color selection UI (dropdown or color swatches).
- Output: Resistance (Ω, kΩ, MΩ), tolerance, temperature coefficient (6-band), min/max range.
- Supported colors: Black, Brown, Red, Orange, Yellow, Green, Blue, Violet, Gray, White, Gold, Silver.
- Example: Brown, Black, Red, Gold → 1kΩ ±5%.

---

### 7. Metric Unit Converter
- Categories: Length, Mass, Voltage, Current, Resistance, Capacitance, Frequency, Power, Temperature.
- For each category, provide common units (e.g., Voltage: µV, mV, V, kV).
- Input: value + source unit + target unit → converted value.
- Prevent incompatible conversions (e.g., length to current).

---

### 8. Frequency and Period Calculator
- f = 1/T, T = 1/f.
- Also compute angular frequency (ω = 2πf).
- Optional wavelength if wave velocity provided (λ = v/f).
- Unit selectors: Hz, kHz, MHz for frequency; s, ms, µs, ns for period.
- Example: 1000 Hz → period = 1 ms.

---

### 9. Ziegler-Nichols PID Tuning Calculator
- Support two methods:
  - **Open-loop reaction curve**: Inputs K (gain), L (dead time), T (time constant). Output P, PI, PID parameters.
  - **Closed-loop ultimate gain**: Inputs Ku (ultimate gain), Pu (ultimate period). Output P, PI, PID parameters.
- Standard ZN formulas must be used (provided in original PRD).
- Also calculate Ki = Kp/Ti, Kd = Kp×Td.
- Warning: "Ziegler-Nichols tuning is an initial estimate; manual adjustment may be required."
- Validation: L cannot be zero; Ku >0.

---

### 10. Op-Amp Gain Calculator
- Configurations: Inverting, Non-inverting, Voltage follower.
- Formulas:
  - Inverting: Av = -Rf/Rin
  - Non-inverting: Av = 1 + Rf/Rin
  - Follower: Av = 1
- Can solve for gain given resistors, or missing resistor given target gain.
- Output: voltage gain, gain in dB, output voltage (if Vin provided).
- Validation: Resistor values >0; non-inverting gain ≥1.

---

### 11. RC Time Constant Calculator
- τ = R × C.
- 5τ settling time.
- Charging: Vc(t) = Vs × (1 - e^(-t/RC)).
- Discharging: Vc(t) = V0 × e^(-t/RC).
- Cutoff frequency: fc = 1/(2πRC).
- Inputs: R, C, Vs, t, charge/discharge mode.
- Example: R=10kΩ, C=100µF → τ=1s, 5τ=5s.

---

### 12. Scribd Link Helper
- **Compliance critical**: Do not bypass paywalls, unlock documents, or violate Scribd ToS.
- Only validate, clean, and open publicly accessible Scribd URLs.
- Functions: Extract document ID, generate clean URL, open in browser, copy link.
- Show error for invalid URLs.

---

## Global Features (Apply to All Tools)

### Input & Validation
- Numeric fields use numeric keyboard.
- Real-time validation where feasible.
- Clear error messages (no generic "error").
- All tools have a Clear/Reset button.

### Result Handling
- Copy result button.
- Formula displayed (text or formatted).
- Auto-calculate on input change or explicit calculate button (choose per tool; scientific calculator should auto-update quick result, but step-by-step only on `=`).

### History (Specific Tools)
- Required history: Scientific calculator, Ohm's law, Voltage divider, PID tuning.
- Store locally (Hive or SharedPreferences).

### Favorites
- User can mark any tool as favorite.
- Favorite tools persist across sessions.

### Search
- Searchable by tool name, keyword, category.

---

## Non-Functional Requirements

### Performance
- App launch <3 seconds on mid-range Android.
- Tool pages open instantly.
- Calculations <100ms.

### Offline
- All calculation tools 100% offline.
- Only Scribd Link Helper requires internet to open URLs.

### Accuracy
- Double precision.
- Support up to 15 decimal places where meaningful.
- Engineering notation optional but nice.

### Accessibility
- Dark mode (required).
- Minimum touch target 48dp.
- Screen reader labels for buttons.

---

## Technical Stack & Architecture

### Framework & State
- Flutter (stable), Material 3.
- State management: Riverpod or Provider (Riverpod preferred).

### Folder Structure (strictly follow)

```
lib/
  core/
    constants/
    theme/
    utils/
    widgets/
    storage/
  features/
    home/
    scientific_calculator/
      presentation/
      logic/
      models/
    ohms_law/
    power_calculator/
    capacitor_decoder/
    voltage_divider/
    resistor_color/
    unit_converter/
    frequency_period/
    pid_calculator/
    opamp_gain/
    rc_time_constant/
    scribd_helper/
```

### Calculation Logic
- Each tool's logic must be pure Dart, separated from UI, unit-testable.
- Example: `OhmsLawCalculator.calculateCurrent(voltage, resistance)`

### Local Storage
- SharedPreferences: theme, favorites, decimal precision, angle mode.
- Hive or Isar: calculation history.

### External Packages (Allowed)
- `flutter_riverpod`
- `go_router`
- `shared_preferences`
- `hive_flutter`
- `url_launcher`
- `intl`
- `math_expressions` (optional, for basic calculator)
- `flutter_svg`

---

## UI/UX Guidelines

### Visual Style
- Professional engineering look.
- Dark technical background (#0B1120), electric blue/cyan accents.
- Rounded cards, minimal shadows.
- Monospace or math-friendly font for formulas.

### Each Tool Page Layout
1. Header (title, back button, favorite icon).
2. Short description.
3. Input section (fields + unit selectors).
4. Action buttons (Calculate, Reset, Copy).
5. Result card (large, prominent).
6. Formula section (with optional expandable "Learn more").
7. History section (if applicable).

---

## Error Handling (Specific Examples Required)

| Scenario | Error Message |
|----------|----------------|
| Empty required fields | "Please enter at least two values." |
| Negative resistance | "Resistance must be greater than 0." |
| Division by zero | "Cannot divide by zero. Check your inputs." |
| Invalid capacitor code | "Invalid code. Example: 104 or 104K." |
| Vout > Vin (passive divider) | "Vout cannot exceed Vin in a passive divider." |
| Invalid Scribd URL | "Please enter a valid Scribd document URL." |

---

## Settings Page

Include:
- Theme: System / Light / Dark.
- Decimal precision (0-6 digits).
- Default angle mode: DEG / RAD.
- Clear all history (with confirmation).
- About / Version.

---

## Testing & Acceptance Criteria (Minimal)

Each tool is complete when:
- UI matches description.
- All formulas are correct and displayed.
- Input validation catches all edge cases (empty, negative, zero, invalid).
- Works in both light and dark mode.
- Works on small phone (e.g., 5") and tablet (10").
- Calculation logic passes unit tests.

**Critical calculator-specific tests**:
- `log2(64)` = 6.
- `sin(90)` in DEG = 1.
- `(2+3)*4` = 20.
- Step-by-step for `2x+4=10` returns at least 3 steps.
- Invalid expression shows error, not crash.

---

## Version Scope (MVP)

**In Scope (Must Have)**:
- All 12 tools with basic functionality.
- Offline for all calculation tools.
- Dark/light mode.
- Favorites and recently used.
- Copy result.
- Input validation.
- Settings.

**Out of Scope (Do Not Build)**:
- Cloud sync, login, user accounts.
- AI assistant, component database.
- PCB design, simulation, SPICE.
- Paywall bypass or document unlocking.
- Advanced graph plotting.
- PDF export (future).

---

## Deliverables Expected from AI

1. **Complete Flutter project** with the above folder structure.
2. **Fully implemented home dashboard** with grid, search, favorites, recent tools.
3. **All 12 tool pages** with logic, UI, validation, and history where required.
4. **The scientific calculator** including `toEval` parser, step-by-step solution output, and landscape/portrait responsive layout.
5. **Unit tests** for calculation logic of all tools (minimum: Ohm’s law, voltage divider, resistor color, RC time constant, and the parser for `log2(64)`).
6. **Dark/light theme** fully functional.
7. **Local storage** for favorites, settings, and calculation history.
8. **Fully functional settings page**.
9. **No crashes** on any invalid input; all error messages as specified.

---

## Final Note

This PRD is **the single source of truth** for building ToolE. Do not deviate from the tool requirements, error messages, or architectural decisions. If any requirement is ambiguous, refer to the original full PRD sections (especially 8.1 for the calculator, 8.9 for PID, and 8.12 for Scribd compliance). The output must be a production-ready, portfolio-quality Flutter app.
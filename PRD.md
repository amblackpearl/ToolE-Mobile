# Product Requirements Document

## Electronics Engineering Toolbox App

## 1. Product Overview

### 1.1 Product Name

**ToolE**
Alternative names: **Electronic ToolBox**, **ElectronicMate**, **ToolE Electronics**, **ElectroCalc Pro**

### 1.2 Product Summary

ToolE is a Flutter-based mobile application designed for electronics engineering students, technicians, hobbyists, and professional engineers. The app provides a collection of practical calculation and conversion tools commonly used in electronics, circuit analysis, embedded systems, control systems, and electrical measurement work.

The application contains 12 main tools:

1. Scientific Calculator
2. Ohm’s Law Calculator
3. Power Calculator
4. Capacitor Code Decoder
5. Voltage Divider Calculator
6. Resistor Color Code Decoder
7. Metric Unit Converter
8. Frequency and Period Calculator
9. Ziegler-Nichols PID Tuning Calculator
10. Op-Amp Gain Calculator
11. RC Time Constant Calculator
12. Scribd Link Helper

The app should be fast, offline-first, mobile-friendly, cleanly designed, and suitable for both classroom learning and field engineering usage.

---

## 2. Problem Statement

Electronics engineering students and professionals often need quick access to formulas, conversions, and component decoding tools while studying, prototyping, troubleshooting, or designing circuits. Currently, users often switch between multiple websites, calculators, notes, and apps to perform simple electronics-related calculations.

This causes:

* Inefficient workflow.
* Higher risk of calculation mistakes.
* Poor experience on mobile devices.
* No unified electronics-focused toolset.
* Dependence on internet access for basic formulas.

ElectroToolbox solves this by combining essential electronics tools into one offline-capable Flutter app with a simple, responsive, and professional interface.

---

## 3. Goals and Objectives

### 3.1 Primary Goals

* Provide a complete toolbox for daily electronics calculations.
* Support both students and professionals.
* Offer fast, accurate, and offline calculations.
* Present formulas clearly so users can learn, not only calculate.
* Build a clean Flutter app that works well on Android first, with future support for iOS, web, and desktop.

### 3.2 Business/Product Goals

* Create a portfolio-quality Flutter app for electronics engineering.
* Make the app suitable for Play Store publication.
* Build a scalable tool architecture so more tools can be added later.
* Provide a professional UI that reflects engineering, precision, and reliability.

### 3.3 User Experience Goals

* Each tool should be accessible within two taps from the home screen.
* Inputs should be simple, validated, and clearly labeled.
* Results should update instantly where possible.
* Formulas should be visible or expandable for learning.
* The app should work without internet for all calculation tools except external link-related features.

---

## 4. Target Users

### 4.1 Primary Users

**Electronics Engineering Students**

Students who need help with circuit theory, basic electronics, control systems, components, and measurement calculations.

**Electronics Technicians**

Technicians who need fast calculations while repairing, testing, or troubleshooting electronic devices.

**Embedded Systems Developers**

Developers who frequently work with resistors, voltage dividers, RC filters, sensors, microcontrollers, and power calculations.

**Professional Electronics Engineers**

Engineers who need a compact reference and calculator app for quick field or design work.

### 4.2 Secondary Users

* Hobbyists and makers.
* Arduino/ESP32 developers.
* Vocational school students.
* Electrical engineering beginners.
* Laboratory assistants.

---

## 5. Product Scope

### 5.1 In Scope

The first version of the app will include:

* 12 electronics tools.
* Offline calculations.
* Mobile-first Flutter UI.
* Light and dark mode.
* Formula display for each tool.
* Input validation and error messages.
* Calculation history for selected tools.
* Favorite tools shortcut.
* Basic responsive layout for mobile and tablet.
* Copy result feature.
* Clear/reset button in every tool.

### 5.2 Out of Scope for Version 1

The following are not required in the first release:

* Cloud sync.
* User login.
* AI assistant.
* Component database.
* PCB design.
* Circuit simulation.
* SPICE simulation.
* Bluetooth/USB measurement integration.
* Paywall bypassing or unauthorized document unlocking.
* Advanced graph plotting.
* Team collaboration.

---

## 6. Platforms

### 6.1 Initial Platform

* Android mobile app.

### 6.2 Future Platforms

* iOS.
* Flutter Web.
* Windows/Linux/macOS desktop.

---

## 7. Core Features

## 7.1 Home Dashboard

### Description

The home screen displays all 12 tools in a clean, categorized dashboard.

### Requirements

The dashboard shall:

* Display tool cards in a responsive grid layout.
* Show icon, tool name, and short description.
* Support search by tool name.
* Support favorite tools.
* Support category filtering.
* Show recently used tools.
* Include light/dark mode toggle.
* Have a professional electronics-themed visual style.

### Suggested Categories

**Calculation**

* Scientific Calculator
* Ohm’s Law Calculator
* Power Calculator
* Voltage Divider Calculator
* RC Time Constant Calculator

**Component Decoder**

* Capacitor Code Decoder
* Resistor Color Code Decoder

**Signal and Control**

* Frequency and Period Calculator
* Ziegler-Nichols PID Calculator

**Circuit Design**

* Op-Amp Gain Calculator

**Conversion**

* Metric Unit Converter

**Utility**

* Scribd Link Helper

---

# 8. Tool Requirements

## 8.1 Scientific Calculator and Advanced Math Solver

### Description

The Scientific Calculator is an advanced mathematical calculation module designed for engineering, electronics, and academic use. It shall support standard scientific calculations, algebra, multivariable algebra, calculus operations, and step-by-step solving. The calculator should work as both a quick calculator and an advanced math solver with WYSIWYG mathematical input.

This feature is not limited to simple arithmetic. It should behave like a compact engineering math workspace that can handle multiline equations, symbolic expressions, calculus notation, and sequential solution explanations.

---

### Functional Requirements

The calculator shall support:

* Basic operations: addition, subtraction, multiplication, and division.
* Parentheses and nested parentheses.
* Decimal numbers.
* Exponents and powers.
* Square root.
* nth root.
* Trigonometric functions: sin, cos, tan.
* Inverse trigonometric functions: asin, acos, atan.
* Logarithm base 10.
* Natural logarithm.
* Custom base logarithm, for example `log2(64)`.
* Constants: π and e.
* Factorial.
* Percentage.
* Degree/radian toggle.
* Clear and delete.
* Copy result.
* Calculation history log using local storage.
* Algebra support.
* Multivariable algebra support.
* Multiline input for systems of equations or grouped algebra problems.
* Matrix input and matrix calculation support, if implemented in the advanced solver.
* Calculus operations:

  * Definite integral.
  * Indefinite integral.
  * Derivative.
  * Limit.
  * Series expansion.
  * Taylor series.
  * Fourier series.
* Step-by-step sequential solving mode with text explanations.
* Responsive calculator layout:

  * Portrait mode displays standard calculator controls.
  * Landscape mode displays scientific and advanced calculator controls.

---

### Input

The calculator shall provide:

* Button-based input.
* Optional physical keyboard input.
* WYSIWYG expression field.
* Multiline mathematical input area.
* Support for algebraic expressions.
* Support for multivariable equations.
* Support for calculus notation.
* Support for visually formatted fractions, exponents, roots, matrices, and grouped equations.
* Input mode tabs or sections for:

  * Standard.
  * Algebra.
  * Calculus.
  * Trigonometry.
  * Matrix, optional.
  * History.

The input display shall use a scrolling text area that visually formats mathematical notation as the user types. Fractions, matrices, multiline algebra equations, calculus expressions, and exponents should be displayed in a readable mathematical format rather than plain text only.

---

### Output

The calculator shall provide:

* Final result.
* Real-time quick calculation result.
* Error message for invalid expressions.
* Optional exact result.
* Decimal approximation result.
* Step-by-step solution output for complex queries.
* Calculation history entry after each successful calculation.
* Copyable result and copyable full solution steps.

For example, if the exact result is a fraction, the calculator should be able to display:

```text
7/3 = 2.333333333333333
```

The calculator should support up to 15 decimal places of precision where mathematically appropriate.

---

### 8.1.1 Core Calculation and Solver Engine

The calculator engine shall include the following components:

#### 8.1.1.1. Input Parsing

The app must correctly parse mathematical expressions using standard order of operations:

* BODMAS.
* PEMDAS.
* Parentheses first.
* Exponents before multiplication and division.
* Multiplication and division before addition and subtraction.
* Left-to-right evaluation for operations with equal precedence.

The parser must safely handle:

* Nested parentheses.
* Negative numbers.
* Implicit multiplication, such as `2π`, `3x`, or `2(x+1)`.
* Function calls, such as `sin(30)`, `log2(64)`, or `sqrt(25)`.
* Algebraic variables.
* Multivariable expressions.
* Multiline equations.
* Calculus notation.
* Matrix notation, if supported.

#### 8.1.1.2. Custom Evaluator: `toEval`

The app must implement a custom translation layer named `toEval`.

The `toEval` layer is responsible for converting user-entered mathematical input into machine-readable expressions that can be processed by the local calculation engine or sent to a backend CAS engine.

The `toEval` layer shall convert:

* LaTeX fractions into division expressions.
* LaTeX square roots into `sqrt()`.
* LaTeX nth roots into `nthRoot()`, `pow()`, or equivalent internal syntax.
* LaTeX exponents into power expressions.
* LaTeX trigonometric functions into evaluator-safe functions.
* LaTeX logarithms into evaluator-safe logarithm expressions.
* LaTeX matrices into valid matrix arrays.
* LaTeX integrals into CAS-compatible integral commands.
* LaTeX derivatives into CAS-compatible derivative commands.
* LaTeX limits into CAS-compatible limit commands.
* LaTeX summation notation into CAS-compatible sum commands.
* Multiline algebra equations into structured equation arrays.

The `toEval` layer must normalize expressions before evaluation. It must prevent malformed syntax from reaching the solver engine.

#### 8.1.1.3 Local Engine and Backend CAS Support

The calculator should support two solving layers:

1. **Local Engine**

   Used for fast real-time calculations, simple arithmetic, trigonometry, logarithms, unit-safe numeric expressions, and quick results.

2. **Backend CAS Engine**

   Used for advanced symbolic operations such as:

   * Algebraic solving.
   * Multivariable systems.
   * Symbolic derivatives.
   * Symbolic integrals.
   * Limits.
   * Series expansion.
   * Taylor series.
   * Fourier series.
   * Step-by-step solving.

If backend CAS is unavailable, the app should still allow local calculations and show a clear message when symbolic solving requires server access.

#### 4. Edge-Case Precision

The engine must handle strict syntax and precision edge cases.

Required behavior:

* `log2(64)` must evaluate exactly to `6`.
* Complex summation expressions must not throw parsing errors when syntax is valid.
* Nested functions must evaluate correctly.
* Expressions with fractions and exponents must preserve precision where possible.
* Decimal output should support up to 15 decimal places.
* Repeating decimals should be rounded safely.
* Invalid expressions must return controlled error messages, not app crashes.

#### 5. Step-by-Step Breakdown

For complex equations, the solver must return an ordered array of sequential solution steps.

Each step must include:

* Step number.
* Brief text explanation.
* Mathematical expression before or after the operation.
* Optional simplified result.
* Optional final conclusion.

Example structure:

```json
[
  {
    "step": 1,
    "title": "Parse the equation",
    "explanation": "Convert the user input into a solvable algebraic expression.",
    "expression": "2x + 4 = 10"
  },
  {
    "step": 2,
    "title": "Move constant term",
    "explanation": "Subtract 4 from both sides of the equation.",
    "expression": "2x = 6"
  },
  {
    "step": 3,
    "title": "Solve for x",
    "explanation": "Divide both sides by 2.",
    "expression": "x = 3"
  }
]
```

For matrix operations, a step may use explanations such as:

```text
Find the determinant of the 3x3 matrix.
```

For calculus operations, steps may include explanations such as:

```text
Apply the power rule to each term.
```

or:

```text
Evaluate the antiderivative at the upper and lower bounds.
```

---

### 8.1.2. User Interface and Control

#### 8.1.2.1. Input Display

The calculator shall include a WYSIWYG input display.

The input display shall:

* Use a scrolling text area.
* Support multiline input.
* Format fractions visually.
* Format exponents visually.
* Format roots visually.
* Format matrices visually.
* Format algebra equations visually.
* Format calculus expressions visually.
* Allow cursor movement and editing.
* Allow delete/backspace behavior.
* Support touch-friendly editing on mobile.

The input area should remain readable for long equations and should not break the layout on small screens.

#### 8.1.2.2. Quick Calculation View

Below the input area, the calculator shall provide a primary result area.

The quick calculation view shall:

* Show real-time results where possible.
* Update after each valid input change.
* Display exact and decimal results when available.
* Show syntax errors clearly.
* Avoid showing misleading results for incomplete expressions.

Example:

```text
Exact: 7/3
Decimal: 2.333333333333333
```

#### 8.1.2.3. Step-by-Step Solution View

When the user presses `=`, complex queries shall show an expandable and collapsible step-by-step solution view.

The step-by-step view shall:

* Display solution steps sequentially.
* Show each step inside a card or list item.
* Include a short explanation for each step.
* Show the mathematical expression for each step.
* Allow users to expand or collapse all steps.
* Allow users to copy the full solution.
* Store the completed solution in the calculation history log.

#### 8.1.2.4. Responsive Layout

The calculator UI shall adapt based on orientation.

##### Portrait Mode

Portrait mode shall prioritize standard calculator use.

It should display:

* Input display.
* Quick result view.
* Standard numeric keypad.
* Basic operators.
* Clear and delete controls.
* Tab button or drawer button for advanced modes.

Portrait mode should include tabs or a bottom sheet for:

* Standard.
* Algebra.
* Calculus.
* Trigonometry.
* History.

##### Landscape Mode

Landscape mode shall provide an advanced scientific layout.

It should display:

* Wider input display.
* Scientific function keys.
* Algebra keys.
* Calculus keys.
* Trigonometry keys.
* Constants.
* History panel, optional.
* Step-by-step panel, optional.

Landscape mode should reduce the need for opening drawers or bottom sheets.

---

### Calculation History Log

The calculator shall save calculation history locally.

The history log shall store:

* Original input.
* Parsed expression, optional.
* Final result.
* Exact result, if available.
* Decimal result, if available.
* Step-by-step solution, if available.
* Calculation mode.
* Timestamp.

History shall support:

* View history.
* Reuse previous expression.
* Copy previous result.
* Delete single history item.
* Clear all history.

Local storage options may include:

* SharedPreferences for simple history.
* Hive for structured calculation history.
* SQLite/Drift for larger structured logs.

---

### Validation Rules

The calculator shall validate:

* Empty input.
* Invalid syntax.
* Unclosed parentheses.
* Unsupported symbols.
* Division by zero.
* Invalid logarithm base.
* Invalid matrix dimensions.
* Invalid integral bounds.
* Invalid derivative variable.
* Invalid limit direction.
* Invalid summation syntax.
* Unsupported CAS operations.

The app must show a specific error message instead of a generic failure whenever possible.

Examples:

```text
Invalid expression. Please check parentheses.
```

```text
log base must be greater than 0 and not equal to 1.
```

```text
Cannot divide by zero.
```

```text
This symbolic operation requires the advanced solver.
```

---

### Acceptance Criteria

The scientific calculator is considered complete when:

* User can perform basic arithmetic correctly.
* User can use parentheses and nested expressions.
* User can calculate powers, roots, logarithms, and trigonometric functions.
* User can switch between degree and radian mode.
* User can input and solve algebra expressions.
* User can enter multiline algebra equations.
* User can solve multivariable algebra problems through the advanced solver.
* User can perform derivative operations.
* User can perform definite and indefinite integral operations.
* User can perform limit calculations.
* User can perform series expansion.
* User can perform Taylor series calculation.
* User can perform Fourier series calculation, if supported by backend CAS.
* User can see real-time quick calculation results.
* User can press `=` to generate step-by-step solutions for complex queries.
* Each step includes a text explanation and mathematical expression.
* User can copy final result.
* User can copy full step-by-step solution.
* Calculation history is saved locally.
* History remains available after closing and reopening the app.
* Portrait mode shows standard calculator layout.
* Landscape mode shows scientific and advanced calculator layout.
* `log2(64)` returns `6` without error.
* Complex valid summation input does not crash the app.
* Decimal results support up to 15 decimal places.
* Invalid expressions show controlled error messages.
* The app does not crash when the user enters malformed mathematical input.

---

### Recommended Implementation Notes

For Flutter implementation, the calculator should be separated into the following internal modules:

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

The `toEval` parser should be unit-tested heavily because it is the most critical part of the calculator system.

Minimum required tests:

* Fraction parsing.
* Exponent parsing.
* Root parsing.
* Trigonometric parsing.
* DEG/RAD behavior.
* Logarithm parsing.
* `log2(64)` parsing.
* Summation parsing.
* Integral parsing.
* Derivative parsing.
* Limit parsing.
* Multiline equation parsing.
* Matrix parsing.
* Invalid syntax handling.
* Decimal precision formatting.


## 8.2 Ohm’s Law Calculator

### Description

Calculates voltage, current, resistance, or power based on Ohm’s law.

### Formula

* V = I × R
* I = V / R
* R = V / I
* P = V × I
* P = I² × R
* P = V² / R

### Functional Requirements

The tool shall allow users to calculate one missing variable from known values.

### Inputs

* Voltage, V.
* Current, I.
* Resistance, R.
* Power, P.

### Output

* Missing variable result.
* Formula used.
* Unit-aware result formatting.

### Validation Rules

* User must leave at least one field empty.
* User must provide enough known values.
* Resistance cannot be negative.
* Current, voltage, and power should accept decimal values.
* Division by zero must be prevented.

### Acceptance Criteria

* If V = 12 and R = 6, the app returns I = 2 A.
* If I = 2 and R = 10, the app returns V = 20 V and P = 40 W.
* If insufficient values are entered, the app shows a clear warning.

---

## 8.3 Power Calculator

### Description

Calculates electrical power using voltage, current, resistance, and energy-related formulas.

### Formula

* P = V × I
* P = I² × R
* P = V² / R
* E = P × t

### Functional Requirements

The tool shall support:

* DC power calculation.
* Power from voltage and current.
* Power from current and resistance.
* Power from voltage and resistance.
* Energy calculation from power and time.

### Inputs

* Voltage.
* Current.
* Resistance.
* Time.
* Unit selector for time: seconds, minutes, hours.

### Outputs

* Power in watts.
* Energy in joules.
* Energy in watt-hours if time is provided.

### Acceptance Criteria

* If V = 12 and I = 2, result is P = 24 W.
* If P = 100 W and time = 2 hours, result is 200 Wh.
* The tool displays the formula used.

---

## 8.4 Capacitor Code Decoder

### Description

Decodes capacitor marking codes into capacitance values.

### User Need

Users need to quickly decode common capacitor codes such as `104`, `473`, or `222`.

### Functional Requirements

The tool shall support:

* 3-digit capacitor codes.
* Optional tolerance letter.
* Output in pF, nF, and µF.
* Common tolerance code decoding.
* Error handling for invalid codes.

### Input

* Capacitor code, e.g. `104K`.

### Output

* Capacitance value.
* Converted units.
* Tolerance if available.

### Example

Code: `104`

Calculation:

* 10 × 10⁴ pF
* 100000 pF
* 100 nF
* 0.1 µF

### Acceptance Criteria

* Input `104` returns `100 nF / 0.1 µF`.
* Input `473` returns `47 nF`.
* Invalid input such as `ABC` shows an error.

---

## 8.5 Voltage Divider Calculator

### Description

Calculates output voltage or resistor values in a voltage divider circuit.

### Formula

Vout = Vin × R2 / (R1 + R2)

### Functional Requirements

The tool shall calculate:

* Vout from Vin, R1, and R2.
* R1 from Vin, Vout, and R2.
* R2 from Vin, Vout, and R1.
* Divider ratio.
* Current through divider.
* Total resistance.

### Inputs

* Input voltage, Vin.
* Resistor R1.
* Resistor R2.
* Optional target Vout.

### Outputs

* Output voltage.
* Divider current.
* Total resistance.
* Power dissipated in each resistor, optional.

### Validation Rules

* Vin must be greater than 0.
* R1 and R2 must be greater than 0.
* Vout cannot be greater than Vin in a passive divider.
* Division by zero must be prevented.

### Acceptance Criteria

* Vin = 12 V, R1 = 10 kΩ, R2 = 10 kΩ returns Vout = 6 V.
* The app warns if calculated resistor values are invalid.
* Result includes formula explanation.

---

## 8.6 Resistor Color Code Decoder

### Description

Decodes resistor color bands into resistance, tolerance, and temperature coefficient.

### Functional Requirements

The tool shall support:

* 4-band resistor.
* 5-band resistor.
* 6-band resistor.
* Color selection UI.
* Tolerance decoding.
* Multiplier decoding.
* Temperature coefficient decoding for 6-band resistors.
* Result in Ω, kΩ, and MΩ.

### Inputs

* Band count.
* Band colors.

### Outputs

* Resistance value.
* Tolerance.
* Temperature coefficient if applicable.
* Minimum and maximum resistance range.

### Supported Colors

* Black
* Brown
* Red
* Orange
* Yellow
* Green
* Blue
* Violet
* Gray
* White
* Gold
* Silver

### Acceptance Criteria

* Brown, Black, Red, Gold returns 1 kΩ ±5%.
* Yellow, Violet, Orange, Gold returns 47 kΩ ±5%.
* Invalid band combinations are blocked or explained.

---

## 8.7 Metric Unit Converter

### Description

Converts common engineering metric units.

### Functional Requirements

The converter shall support:

**Length**

* mm, cm, m, km, inch, foot.

**Mass**

* mg, g, kg.

**Voltage**

* µV, mV, V, kV.

**Current**

* µA, mA, A.

**Resistance**

* Ω, kΩ, MΩ.

**Capacitance**

* pF, nF, µF, mF, F.

**Frequency**

* Hz, kHz, MHz, GHz.

**Power**

* mW, W, kW.

**Temperature**

* Celsius, Fahrenheit, Kelvin.

### Inputs

* Numeric value.
* Source unit.
* Target unit.

### Output

* Converted value.

### Acceptance Criteria

* 1000 mV converts to 1 V.
* 1 kΩ converts to 1000 Ω.
* 100 nF converts to 0.1 µF.
* Invalid or incompatible unit conversions are prevented.

---

## 8.8 Frequency and Period Calculator

### Description

Calculates frequency, period, angular frequency, and optional wavelength.

### Formula

* f = 1 / T
* T = 1 / f
* ω = 2πf
* λ = v / f

### Functional Requirements

The tool shall calculate:

* Frequency from period.
* Period from frequency.
* Angular frequency.
* Wavelength if wave velocity is provided.

### Inputs

* Frequency.
* Period.
* Optional wave velocity.
* Unit selector for frequency: Hz, kHz, MHz.
* Unit selector for period: s, ms, µs, ns.

### Outputs

* Frequency.
* Period.
* Angular frequency in rad/s.
* Wavelength if applicable.

### Acceptance Criteria

* Frequency = 1000 Hz returns period = 1 ms.
* Period = 20 ms returns frequency = 50 Hz.
* Result includes angular frequency.

---

## 8.9 Ziegler-Nichols PID Tuning Calculator

### Description

Calculates PID controller parameters using Ziegler-Nichols tuning methods.

### Notes

The app should label this correctly as **Ziegler-Nichols**, not “Nicholas Zeigler”.

### Supported Methods

Version 1 should support:

1. Open-loop reaction curve method.
2. Closed-loop ultimate gain method.

### Method 1: Open-loop Reaction Curve

Inputs:

* Process gain, K.
* Dead time, L.
* Time constant, T.

Outputs:

* P controller gain.
* PI controller gain and integral time.
* PID controller gain, integral time, and derivative time.

Typical Ziegler-Nichols open-loop formulas:

P:

* Kp = T / (K × L)

PI:

* Kp = 0.9T / (K × L)
* Ti = 3.33L

PID:

* Kp = 1.2T / (K × L)
* Ti = 2L
* Td = 0.5L

### Method 2: Closed-loop Ultimate Gain

Inputs:

* Ultimate gain, Ku.
* Ultimate period, Pu.

Outputs:

P:

* Kp = 0.5Ku

PI:

* Kp = 0.45Ku
* Ti = Pu / 1.2

PID:

* Kp = 0.6Ku
* Ti = Pu / 2
* Td = Pu / 8

### Additional Output

The app may also calculate:

* Ki = Kp / Ti
* Kd = Kp × Td

### Acceptance Criteria

* User can switch between open-loop and closed-loop methods.
* User can calculate P, PI, or PID values.
* The app shows a warning that Ziegler-Nichols tuning is an initial estimate and may require manual adjustment.
* Invalid values such as zero dead time are rejected.

---

## 8.10 Op-Amp Gain Calculator

### Description

Calculates gain and resistor values for common op-amp configurations.

### Supported Configurations

* Inverting amplifier.
* Non-inverting amplifier.
* Voltage follower.
* Differential amplifier, optional for future version.

### Formulas

Inverting amplifier:

* Av = -Rf / Rin

Non-inverting amplifier:

* Av = 1 + Rf / Rin

Voltage follower:

* Av = 1

### Functional Requirements

The tool shall calculate:

* Gain from resistor values.
* Feedback resistor from target gain.
* Input resistor from target gain.
* Output voltage from input voltage and gain.

### Inputs

* Amplifier type.
* Rin.
* Rf.
* Vin.
* Target gain, optional.

### Outputs

* Voltage gain.
* Gain in dB.
* Output voltage.
* Missing resistor value if target gain is used.

### Validation Rules

* Resistor values must be positive.
* Non-inverting gain must be at least 1.
* Output voltage may show warning if it exceeds assumed supply rails.

### Acceptance Criteria

* Inverting amplifier with Rf = 10 kΩ and Rin = 1 kΩ returns gain = -10.
* Non-inverting amplifier with Rf = 9 kΩ and Rin = 1 kΩ returns gain = 10.
* Voltage follower returns gain = 1.

---

## 8.11 RC Time Constant Calculator

### Description

Calculates RC time constant, charging behavior, cutoff frequency, and estimated charge/discharge levels.

### Formula

* τ = R × C
* Vc(t) = Vs × (1 - e^(-t/RC)) for charging
* Vc(t) = V0 × e^(-t/RC) for discharging
* fc = 1 / (2πRC)

### Functional Requirements

The tool shall calculate:

* Time constant.
* 5τ settling time.
* Capacitor charging voltage at time t.
* Capacitor discharging voltage at time t.
* RC low-pass/high-pass cutoff frequency.

### Inputs

* Resistance.
* Capacitance.
* Supply voltage.
* Time.
* Mode: charge or discharge.

### Outputs

* τ in seconds.
* 5τ time.
* Capacitor voltage at selected time.
* Cutoff frequency.

### Acceptance Criteria

* R = 10 kΩ and C = 100 µF returns τ = 1 second.
* The app shows 5τ = 5 seconds.
* The app calculates cutoff frequency correctly.

---

## 8.12 Scribd Link Helper

### Description

A utility that helps users clean, validate, and open Scribd document links.

### Important Compliance Requirement

This feature must not bypass paywalls, remove access restrictions, unlock copyrighted documents, or violate Scribd’s terms of service. It should only process publicly accessible links and help users format or open valid URLs.

### Functional Requirements

The tool shall support:

* Scribd link input.
* URL validation.
* Extraction of document ID if available.
* Clean URL generation.
* Open link in browser.
* Copy cleaned link.
* Error message for invalid links.

### Inputs

* Scribd URL.

### Outputs

* Cleaned Scribd URL.
* Document ID if detected.
* Open button.
* Copy button.

### Acceptance Criteria

* Valid Scribd document links are parsed correctly.
* Invalid URLs show an error.
* The app does not claim to bypass restrictions or unlock protected content.

---

# 9. Global Functional Requirements

## 9.1 Navigation

The app shall include:

* Home dashboard.
* Tool detail pages.
* Back navigation.
* Search bar.
* Favorites.
* Recently used tools.

## 9.2 Result Handling

Every calculator tool shall include:

* Calculate button or auto-calculate mode.
* Clear/reset button.
* Copy result button.
* Formula display.
* Error handling.
* Unit selection where needed.

## 9.3 Formula Explanation

Each tool shall provide:

* Formula used.
* Short explanation.
* Example calculation.
* Optional expandable “Learn” section.

## 9.4 History

The app should store recent calculations locally.

Minimum history requirements:

* Scientific calculator history.
* Ohm’s law calculation history.
* Voltage divider history.
* PID tuning history.

Data should be stored locally using Hive, SharedPreferences, SQLite, or another local storage solution.

## 9.5 Favorites

Users can mark tools as favorites.

Favorite tools should appear at the top of the dashboard or inside a dedicated favorites section.

## 9.6 Search

Users can search tools by:

* Tool name.
* Formula keyword.
* Component type.
* Category.

Example searches:

* “resistor”
* “pid”
* “frequency”
* “ohm”
* “capacitor”
* “voltage”

---

# 10. Non-Functional Requirements

## 10.1 Performance

* App launch time should be under 3 seconds on a mid-range Android device.
* Tool pages should open instantly.
* Calculations should complete in under 100 ms.
* UI should maintain smooth 60 FPS interactions where possible.

## 10.2 Offline Support

* All calculation tools must work offline.
* Only external URL opening requires internet.
* Formula references should be bundled inside the app.

## 10.3 Reliability

* The app must not crash on invalid input.
* All numeric fields must handle empty, decimal, and invalid values safely.
* Division by zero must be blocked.
* Overflow and extremely large results should be formatted correctly.

## 10.4 Accuracy

* Calculations should use double precision.
* Results should support engineering notation.
* Unit conversion should avoid unnecessary rounding.
* Users should be able to configure decimal precision.

## 10.5 Accessibility

The app should support:

* Dark mode.
* High contrast text.
* Large tap targets.
* Screen reader labels where possible.
* Clear error messages.
* Minimum touch target size of 48 dp.

## 10.6 Responsiveness

The app should support:

* Small Android phones.
* Large Android phones.
* Tablets.
* Portrait orientation.
* Optional landscape support for scientific calculator.

---

# 11. UI/UX Requirements

## 11.1 Visual Style

The app should have a professional electronics engineering style.

Recommended design direction:

* Dark technical interface.
* Circuit-inspired accent lines.
* Rounded cards.
* Clean typography.
* Minimal shadows.
* Distinct icons for each tool.
* High readability.

## 11.2 Color Theme

Suggested theme:

* Primary: Electric blue or cyan.
* Secondary: Green or amber.
* Background light: #F7F9FC.
* Background dark: #0B1120.
* Card dark: #111827.
* Text dark mode: #E5E7EB.
* Warning: Amber.
* Error: Red.
* Success: Green.

## 11.3 Typography

Recommended:

* App title: bold, large.
* Tool names: semi-bold.
* Formula text: monospace or math-friendly font.
* Results: large and prominent.

## 11.4 Tool Page Layout

Each tool page should include:

1. Header with title and back button.
2. Short description.
3. Input section.
4. Unit selectors.
5. Calculate/reset buttons.
6. Result card.
7. Formula section.
8. History section, optional.

## 11.5 Input Design

Input fields should:

* Use numeric keyboard where appropriate.
* Show unit suffix.
* Validate in real time.
* Display helper text.
* Prevent invalid unit combinations.

---

# 12. Technical Requirements

## 12.1 Framework

* Flutter stable channel.
* Dart language.
* Material 3 design system.

## 12.2 Suggested Architecture

Recommended architecture:

* Feature-based folder structure.
* Clean separation between UI, calculation logic, and models.
* Calculator formulas should be implemented as pure Dart functions.
* State management using Provider, Riverpod, Bloc, or GetX.

Recommended for this app: **Riverpod** or **Provider**.

## 12.3 Suggested Folder Structure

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

    power_calculator/
      presentation/
      logic/

    capacitor_decoder/
      presentation/
      logic/

    voltage_divider/
      presentation/
      logic/

    resistor_color/
      presentation/
      logic/

    unit_converter/
      presentation/
      logic/

    frequency_period/
      presentation/
      logic/

    pid_calculator/
      presentation/
      logic/

    opamp_gain/
      presentation/
      logic/

    rc_time_constant/
      presentation/
      logic/

    scribd_helper/
      presentation/
      logic/
```

## 12.4 Calculation Logic

All calculation logic should be:

* Independent from UI.
* Unit-testable.
* Written as reusable Dart services or utility classes.
* Covered by automated tests.

Example:

```text
OhmsLawCalculator.calculateCurrent(voltage, resistance)
VoltageDividerCalculator.calculateVout(vin, r1, r2)
RcCalculator.calculateTimeConstant(resistance, capacitance)
```

## 12.5 Local Storage

Local storage should be used for:

* Theme preference.
* Favorite tools.
* Recently used tools.
* Calculation history.
* Decimal precision setting.

Recommended options:

* SharedPreferences for simple settings.
* Hive or Isar for calculation history.

## 12.6 External Packages

Possible Flutter packages:

* `flutter_riverpod` or `provider`
* `go_router`
* `shared_preferences`
* `hive`
* `url_launcher`
* `intl`
* `math_expressions`, if needed for scientific calculator
* `flutter_svg`, if using SVG icons

---

# 13. Data Models

## 13.1 Tool Model

```dart
class ToolItem {
  final String id;
  final String name;
  final String description;
  final String category;
  final String icon;
  final bool isFavorite;
}
```

## 13.2 Calculation History Model

```dart
class CalculationHistory {
  final String id;
  final String toolId;
  final String inputSummary;
  final String resultSummary;
  final DateTime createdAt;
}
```

## 13.3 Unit Conversion Model

```dart
class UnitConversion {
  final String category;
  final String fromUnit;
  final String toUnit;
  final double inputValue;
  final double outputValue;
}
```

---

# 14. Error Handling Requirements

The app shall handle:

* Empty input.
* Invalid number format.
* Division by zero.
* Negative resistance.
* Invalid unit conversion.
* Invalid capacitor code.
* Invalid resistor band combination.
* Invalid URL.
* Extremely large or small values.

Error messages should be simple and specific.

Examples:

* “Resistance must be greater than 0.”
* “Please enter at least two known values.”
* “Invalid capacitor code. Example format: 104 or 104K.”
* “Vout cannot be greater than Vin for a passive voltage divider.”

---

# 15. Settings

The app should include a settings page.

Settings should include:

* Theme: system, light, dark.
* Decimal precision.
* Default angle mode: DEG or RAD.
* Default unit display style.
* Clear calculation history.
* About app.
* Version number.

---

# 16. Analytics and Event Tracking

For privacy-friendly analytics, the app may track:

* Most used tools.
* App open count.
* Error frequency.
* Favorite tool usage.

The app should not collect sensitive personal data.

Analytics should be optional and disabled if privacy is a concern.

---

# 17. Security and Privacy

The app should:

* Not require login.
* Not collect personal information.
* Store data locally by default.
* Ask permission only when needed.
* Use safe URL launching.
* Avoid executing external scripts or unknown links.

For the Scribd Link Helper:

* Only open valid Scribd URLs.
* Do not scrape protected content.
* Do not bypass authentication.
* Do not download restricted documents.

---

# 18. Monetization Options

Possible monetization for future versions:

* Free app with ads.
* Paid ad-free version.
* One-time Pro upgrade.
* Premium advanced tools.
* Export calculation reports as PDF.
* Advanced graphing tools.
* Component database.

Version 1 should focus on usability and portfolio value first.

---

# 19. Future Enhancements

Potential future features:

* SMD resistor code decoder.
* Inductor color code decoder.
* LED resistor calculator.
* Battery life calculator.
* Buck/boost converter calculator.
* ADC voltage resolution calculator.
* PWM frequency calculator.
* 555 timer calculator.
* BJT bias calculator.
* MOSFET gate resistor calculator.
* Wire gauge calculator.
* PCB trace width calculator.
* Logic gate calculator.
* Karnaugh map solver.
* Embedded systems pinout reference.
* Export results to PDF.
* Graph plotting for RC charge/discharge.
* Offline electronics formula reference.

---

# 20. User Stories

## Student User Stories

As an electronics student, I want to calculate Ohm’s law quickly so that I can solve circuit problems faster.

As an electronics student, I want to decode resistor colors so that I can identify components during lab work.

As an electronics student, I want to see formulas so that I can understand how the result is calculated.

As a control systems student, I want to calculate PID parameters using Ziegler-Nichols so that I can estimate initial controller tuning values.

## Professional User Stories

As an electronics engineer, I want fast voltage divider calculation so that I can design sensor input circuits.

As a technician, I want a capacitor decoder so that I can identify capacitor values during repair work.

As an embedded developer, I want RC time constant calculation so that I can design simple filters and delay circuits.

As a field engineer, I want the app to work offline so that I can use it without internet access.

---

# 21. Acceptance Criteria Summary

The app is considered ready for version 1 release when:

* All 12 tools are implemented.
* All tools have input validation.
* All tools display correct formula and result.
* The app supports light and dark mode.
* The app works offline for calculation tools.
* The app does not crash on invalid input.
* The app stores favorites locally.
* The app stores recent tools locally.
* Scientific calculator supports DEG/RAD mode.
* PID calculator supports open-loop and closed-loop Ziegler-Nichols methods.
* Scribd Link Helper only validates and formats public links.
* UI is responsive on common Android screen sizes.
* Core calculation logic has unit tests.

---

# 22. Minimum Viable Product

The MVP should include:

1. Home dashboard.
2. All 12 tool pages.
3. Basic calculation functionality.
4. Formula display.
5. Input validation.
6. Dark/light mode.
7. Favorites.
8. Recently used tools.
9. Local settings.
10. Copy result feature.

The MVP does not need:

* Cloud sync.
* Login.
* Ads.
* PDF export.
* Advanced graphing.
* AI features.

---

# 23. Release Plan

## Version 0.1 — Prototype

* Build home dashboard.
* Implement navigation.
* Implement 3 tools:

  * Ohm’s Law Calculator
  * Voltage Divider Calculator
  * Resistor Color Code Decoder

## Version 0.2 — Core Tools

Add:

* Power Calculator
* Capacitor Code Decoder
* RC Time Constant Calculator
* Frequency and Period Calculator

## Version 0.3 — Advanced Tools

Add:

* Scientific Calculator
* Ziegler-Nichols PID Calculator
* Op-Amp Gain Calculator
* Metric Unit Converter
* Scribd Link Helper

## Version 0.4 — Polish

Add:

* Dark/light mode.
* Favorites.
* Recently used tools.
* History.
* Better validation.
* Unit tests.
* UI refinement.

## Version 1.0 — Public Release

* Final QA.
* App icon.
* Splash screen.
* Play Store metadata.
* Privacy policy.
* Release build.

---

# 24. Risks and Mitigation

## Risk: Formula Accuracy Errors

Mitigation:

* Write unit tests.
* Compare results with trusted references.
* Use clear formula definitions.

## Risk: Scientific Calculator Complexity

Mitigation:

* Use a stable math parser package.
* Start with basic functions.
* Add advanced symbolic features later.

## Risk: Poor Mobile UX

Mitigation:

* Use mobile-first design.
* Test on small screens.
* Use large touch targets.

## Risk: Misuse of Scribd Link Helper

Mitigation:

* Clearly define it as a link formatter/validator.
* Do not implement paywall bypass behavior.
* Show compliance notice inside the tool.

## Risk: App Becomes Too Large or Confusing

Mitigation:

* Categorize tools clearly.
* Add search.
* Add favorites.
* Keep each tool page simple.

---

# 25. Success Metrics

The app’s success can be measured by:

* Tool calculation accuracy.
* Crash-free sessions.
* Daily active users.
* Number of repeated uses.
* Average tools used per session.
* User retention after 7 days.
* Positive feedback from electronics students.
* Play Store rating.
* Portfolio presentation quality.

---

# 26. Definition of Done

A feature is considered done when:

* UI is implemented.
* Calculation logic is implemented.
* Input validation is implemented.
* Result formatting is implemented.
* Formula is displayed.
* Error state is handled.
* Unit tests are written for calculation logic.
* Feature works in light and dark mode.
* Feature works on small and large screens.
* Code is reviewed and cleaned.

---

# 27. Recommended Priority

## High Priority

* Home Dashboard
* Scientific Calculator
* Ohm’s Law Calculator
* Power Calculator
* Voltage Divider Calculator
* Resistor Color Code Decoder
* Unit Converter
* Input validation
* Dark/light mode

## Medium Priority

* Capacitor Decoder
* Frequency and Period Calculator
* RC Time Constant Calculator
* Op-Amp Gain Calculator
* Favorites
* History

## Lower Priority

* Ziegler-Nichols PID Calculator
* Scribd Link Helper
* Advanced settings
* Export feature
* Graphing

---

# 28. Final Product Vision

ElectroToolbox should become a practical, reliable, and professional engineering companion app. It should feel like a compact digital toolbox for electronics work: fast enough for field use, clear enough for students, and accurate enough for professional engineering calculations.

The first release should prioritize correctness, clean UX, offline functionality, and strong technical structure. Future releases can expand into advanced engineering tools, graphing, component databases, and embedded systems references.

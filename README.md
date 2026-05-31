# ToolE

ToolE is a Flutter-based mobile application designed for electronics engineering students, technicians, hobbyists, and professional engineers.

## What it does

Electronics engineering students and professionals often need quick access to formulas, conversions, and component decoding tools while studying, prototyping, troubleshooting, or designing circuits. Currently, users often switch between multiple websites, calculators, notes, and apps to perform simple electronics-related calculations. 

ToolE solves this by combining essential electronics tools into one offline-capable app with a simple, responsive, and professional interface. The app provides a collection of practical calculation and conversion tools commonly used in electronics, circuit analysis, embedded systems, control systems, and electrical measurement work.

## Features

- **Offline-First:** All calculation tools work completely offline without requiring an internet connection.
- **Formulas Included:** Each tool displays the formulas behind the calculations to help you learn and understand.
- **Fast & Accurate:** Double-precision calculations, engineering notation support, and real-time input validation.
- **Clean UI:** A professional, responsive, electronics-themed interface with full support for both dark and light modes.
- **Search & Favorites:** Easily find the tools you need and bookmark your most-used ones for quick access.
- **Calculation History:** Keep track of your recent calculations locally on your device.

## Highlights

- **Professional Design:** Features circuit-inspired accent lines, rounded cards, clean typography, and a distinct technical interface.
- **Mobile-First & Responsive:** Optimized for both small and large Android phones as well as tablets.
- **Privacy-Focused:** No login required, no personal data collection, and local data storage by default.
- **Robust Architecture:** Built with clean separation between UI, calculation logic, and models to ensure scalability and maintainability.

## Module Market

The application architecture is designed around isolated modules for each feature. The core logic for calculators, decoders, and converters are written as reusable, unit-testable pure Dart functions independent of the UI. This allows for easy expansion into new modules like PCB trace width calculators, logic gate solvers, or 555 timer calculators in future versions.

## Feature catalog

ToolE currently contains 12 main tools out of the box:

### Calculation
- **Scientific Calculator:** Advanced math solver with step-by-step solutions, calculus operations, and WYSIWYG input.
- **Ohm’s Law Calculator:** Quickly calculate voltage, current, resistance, or power.
- **Power Calculator:** Compute DC power and energy from voltage, current, resistance, and time.
- **Voltage Divider Calculator:** Calculate Vout, R1, or R2 for passive voltage divider circuits.
- **RC Time Constant Calculator:** Calculate τ, 5τ settling time, and cutoff frequency for RC circuits.

### Component Decoder
- **Capacitor Code Decoder:** Decode 3-digit capacitor markings (e.g., `104K`) into pF, nF, and µF.
- **Resistor Color Code Decoder:** Decode 4, 5, and 6-band resistors into resistance, tolerance, and temperature coefficient.

### Signal and Control
- **Frequency and Period Calculator:** Convert between frequency, period, angular frequency, and wavelength.
- **Ziegler-Nichols PID Tuning Calculator:** Calculate P, PI, and PID controller parameters using open-loop and closed-loop methods.

### Circuit Design
- **Op-Amp Gain Calculator:** Calculate gain and resistor values for inverting, non-inverting, and voltage follower configurations.

### Conversion
- **Metric Unit Converter:** Convert common engineering units (Length, Mass, Voltage, Current, Resistance, Capacitance, Frequency, Power, Temperature).

### Utility
- **Scribd Link Helper:** A utility to cleanly format and validate public Scribd document URLs.

## Tech stack

- **Framework:** Flutter (stable channel)
- **Language:** Dart
- **Design System:** Material 3
- **State Management:** Riverpod / Provider
- **Local Storage:** SharedPreferences (for settings) and Hive/Isar (for history logging)
- **Architecture:** Feature-based folder structure

## Build and install

To build and run this project locally, ensure you have [Flutter](https://flutter.dev/docs/get-started/install) installed on your system.

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd toole
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app on a connected device or emulator:**
   ```bash
   flutter run
   ```

4. **Build APK for Android:**
   ```bash
   flutter build apk --release
   ```

## Contributing

Contributions are welcome! If you would like to add a new tool or fix a bug, please follow these steps:

1. Fork the repository.
2. Create a new branch for your feature or bug fix (`git checkout -b feature/your-feature-name`).
3. Ensure your code follows the established feature-based architecture.
4. Write unit tests for any new calculation logic.
5. Ensure all existing tests pass and the app builds successfully.
6. Commit your changes with descriptive messages.
7. Push your branch to your fork (`git push origin feature/your-feature-name`).
8. Open a Pull Request for review.

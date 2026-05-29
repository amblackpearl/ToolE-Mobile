import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toole/core/storage/history_repository.dart';
import 'package:toole/core/storage/preferences_repository.dart';
import 'package:toole/features/scientific_calculator/presentation/scientific_calculator_page.dart';

void main() {
  testWidgets('scientific calculator exposes PRD input tabs and math keypad', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          historyRepositoryProvider.overrideWithValue(HistoryRepository.memory()),
        ],
        child: const MaterialApp(home: SizedBox(width: 1200, height: 1200, child: ScientificCalculatorPage())),
      ),
    );

    expect(find.text('Standard'), findsOneWidget);
    expect(find.text('Algebra'), findsOneWidget);
    expect(find.text('Calculus'), findsOneWidget);
    expect(find.text('Trig'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('7'), findsOneWidget);
    expect(find.text('DEL'), findsOneWidget);
    expect(find.text('C'), findsOneWidget);

    await tester.tap(find.text('7'));
    await tester.ensureVisible(find.text('+').first);
    await tester.tap(find.text('+').first);
    await tester.ensureVisible(find.text('3'));
    await tester.tap(find.text('3'));
    await tester.pump();

    expect(find.text('Exact'), findsOneWidget);
    expect(find.text('Decimal'), findsOneWidget);
    expect(find.textContaining('10'), findsWidgets);
  });

  testWidgets('scientific calculator shows advanced solver fallback for calculus syntax', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          historyRepositoryProvider.overrideWithValue(HistoryRepository.memory()),
        ],
        child: const MaterialApp(home: SizedBox(width: 1200, height: 1200, child: ScientificCalculatorPage())),
      ),
    );

    await tester.tap(find.text('Calculus'));
    await tester.pump();
    await tester.ensureVisible(find.text(r'\int_a^b'));
    await tester.tap(find.text(r'\int_a^b'));
    await tester.ensureVisible(find.text('=').first);
    await tester.tap(find.text('=').first);
    await tester.pump();

    expect(find.text('This requires the advanced solver.'), findsOneWidget);
  });

  testWidgets('scientific calculator input hides raw latex commands in normal editing', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          historyRepositoryProvider.overrideWithValue(HistoryRepository.memory()),
        ],
        child: const MaterialApp(home: SizedBox(width: 1200, height: 1200, child: ScientificCalculatorPage())),
      ),
    );

    await tester.tap(find.text('Calculus'));
    await tester.pump();
    await tester.ensureVisible(find.text(r'\int_a^b'));
    await tester.tap(find.text(r'\int_a^b'));
    await tester.pump();

    expect(find.text('Math preview appears here'), findsNothing);
    expect(find.byType(TextField), findsNothing);
    expect(find.textContaining(r'\int_0^1'), findsNothing);
  });

  testWidgets('scientific calculator left and right buttons move cursor for insertion', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          historyRepositoryProvider.overrideWithValue(HistoryRepository.memory()),
        ],
        child: const MaterialApp(home: SizedBox(width: 1200, height: 1200, child: ScientificCalculatorPage())),
      ),
    );

    await tester.tap(find.text('1'));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('←'));
    await tester.tap(find.text('2'));
    await tester.pump();

    await tester.tap(find.text('=').first);
    await tester.pump();

    expect(find.textContaining('123'), findsWidgets);
  });
}

import 'package:flutter/widget_previews.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:toole/core/storage/preferences_repository.dart';
import 'package:toole/core/storage/history_repository.dart';
import 'package:toole/features/scientific_calculator/presentation/scientific_calculator_page.dart';

class FakePreferencesRepository implements PreferencesRepository {
  @override
  String get angleMode => 'deg';

  @override
  Future<void> setAngleMode(String value) async {}

  @override
  int get decimalPrecision => 6;

  @override
  Future<void> setDecimalPrecision(int value) async {}

  @override
  List<String> get favorites => [];

  @override
  Future<void> setFavorites(List<String> values) async {}

  @override
  List<String> get recentTools => [];

  @override
  Future<void> setRecentTools(List<String> values) async {}

  @override
  String get themeMode => 'system';

  @override
  Future<void> setThemeMode(String value) async {}
}

class FakeHistoryRepository implements HistoryRepository {
  @override
  List<Map<String, dynamic>> entriesForTool(String toolId) => [];

  @override
  Future<void> addEntry({
    required String toolId,
    required String inputSummary,
    required String resultSummary,
  }) async {}

  @override
  Future<void> clearAll() async {}

  @override
  Future<void> clearTool(String toolId) async {}
}

@Preview(name: 'scientific_calculator')
Widget scientificCalculatorPage() {
  return ProviderScope(
    overrides: [
      preferencesRepositoryProvider.overrideWithValue(FakePreferencesRepository()),
      historyRepositoryProvider.overrideWithValue(FakeHistoryRepository()),
    ],
    child: const MaterialApp(
      home: Scaffold(
        body: ScientificCalculatorPage(),
      ),
    ),
  );
}

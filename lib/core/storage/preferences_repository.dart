import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw StateError('SharedPreferences must be overridden at startup.');
});

final preferencesRepositoryProvider = Provider<PreferencesRepository>((ref) {
  return PreferencesRepository(ref.watch(sharedPreferencesProvider));
});

final favoritesProvider = StateProvider<List<String>>((ref) => ref.watch(preferencesRepositoryProvider).favorites);
final recentToolsProvider = StateProvider<List<String>>((ref) => ref.watch(preferencesRepositoryProvider).recentTools);
final decimalPrecisionProvider = StateProvider<int>((ref) => ref.watch(preferencesRepositoryProvider).decimalPrecision);
final angleModeProvider = StateProvider<String>((ref) => ref.watch(preferencesRepositoryProvider).angleMode);
final themeModeProvider = StateProvider<String>((ref) => ref.watch(preferencesRepositoryProvider).themeMode);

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

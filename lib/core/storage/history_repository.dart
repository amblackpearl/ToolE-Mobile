import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../constants/app_constants.dart';

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  return HistoryRepository(Hive.box<Map>(AppConstants.historyBoxName));
});

class HistoryRepository {
  HistoryRepository(this._box);
  HistoryRepository.memory() : _box = null;

  final Box<Map>? _box;

  final List<Map<String, dynamic>> _memoryEntries = [];

  List<Map<String, dynamic>> entriesForTool(String toolId) {
    final values = _box?.values.map((entry) => Map<String, dynamic>.from(entry)).toList() ?? _memoryEntries;
    return values.where((entry) => entry['toolId'] == toolId).toList()
      ..sort((a, b) => (b['createdAt'] as String).compareTo(a['createdAt'] as String));
  }

  Future<void> addEntry({
    required String toolId,
    required String inputSummary,
    required String resultSummary,
  }) async {
    final entry = {
      'toolId': toolId,
      'inputSummary': inputSummary,
      'resultSummary': resultSummary,
      'createdAt': DateTime.now().toIso8601String(),
    };
    if (_box == null) {
      _memoryEntries.add(entry);
      return;
    }
    await _box.add(entry);
  }

  Future<void> clearTool(String toolId) async {
    if (_box == null) {
      _memoryEntries.removeWhere((entry) => entry['toolId'] == toolId);
      return;
    }
    final keys = _box.keys.where((key) => _box.get(key)?['toolId'] == toolId).toList();
    await _box.deleteAll(keys);
  }

  Future<void> clearAll() async {
    if (_box == null) {
      _memoryEntries.clear();
      return;
    }
    await _box.clear();
  }
}

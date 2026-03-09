import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/theme/app_theme_state.dart';
import '../../domain/entities/calculator_memory.dart';
import '../../domain/entities/history_entry.dart';

/// Keys para SharedPreferences
class StorageKeys {
  StorageKeys._();
  
  static const String themeState = 'theme_state';
  static const String history = 'history';
  static const String memory = 'memory';
  static const int maxHistoryItems = 50;
}

/// DataSource local para persistencia
abstract class LocalDataSource {
  Future<AppThemeState> getThemeState();
  Future<void> saveThemeState(AppThemeState state);
  
  Future<List<HistoryEntry>> getHistory();
  Future<void> addHistoryEntry(HistoryEntry entry);
  Future<void> clearHistory();
  Future<void> deleteHistoryEntry(String id);
  
  Future<CalculatorMemory> getMemory();
  Future<void> saveMemory(CalculatorMemory memory);
}

/// Implementación con SharedPreferences
class LocalDataSourceImpl implements LocalDataSource {
  LocalDataSourceImpl({required this.prefs});

  final SharedPreferences prefs;

  @override
  Future<AppThemeState> getThemeState() async {
    final jsonString = prefs.getString(StorageKeys.themeState);
    if (jsonString == null) {
      return const AppThemeState();
    }
    return AppThemeState.fromJson(json.decode(jsonString));
  }

  @override
  Future<void> saveThemeState(AppThemeState state) async {
    await prefs.setString(
      StorageKeys.themeState,
      json.encode(state.toJson()),
    );
  }

  @override
  Future<List<HistoryEntry>> getHistory() async {
    final jsonString = prefs.getString(StorageKeys.history);
    if (jsonString == null) {
      return [];
    }
    
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList
        .map((item) => HistoryEntry.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> addHistoryEntry(HistoryEntry entry) async {
    final history = await getHistory();
    history.insert(0, entry);
    
    // Limitar a maxHistoryItems
    if (history.length > StorageKeys.maxHistoryItems) {
      history.removeRange(StorageKeys.maxHistoryItems, history.length);
    }
    
    await _saveHistoryList(history);
  }

  @override
  Future<void> clearHistory() async {
    await prefs.remove(StorageKeys.history);
  }

  @override
  Future<void> deleteHistoryEntry(String id) async {
    final history = await getHistory();
    history.removeWhere((entry) => entry.id == id);
    await _saveHistoryList(history);
  }

  Future<void> _saveHistoryList(List<HistoryEntry> history) async {
    final jsonList = history.map((e) => e.toJson()).toList();
    await prefs.setString(StorageKeys.history, json.encode(jsonList));
  }

  @override
  Future<CalculatorMemory> getMemory() async {
    final jsonString = prefs.getString(StorageKeys.memory);
    if (jsonString == null) {
      return const CalculatorMemory();
    }
    return CalculatorMemory.fromJson(json.decode(jsonString));
  }

  @override
  Future<void> saveMemory(CalculatorMemory memory) async {
    await prefs.setString(
      StorageKeys.memory,
      json.encode(memory.toJson()),
    );
  }
}

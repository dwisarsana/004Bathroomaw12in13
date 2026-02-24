import 'dart:convert';
import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/storage/storage_service.dart';
import '../models/history_item.dart';

class AppProvider extends ChangeNotifier {
  final StorageService _storage;

  bool _isDarkMode = false;
  bool _isPremiumMock = false;
  bool _isQuickRitual = false;

  AppProvider(this._storage) {
    _loadSettings();
  }

  bool get isDarkMode => _isDarkMode;
  bool get isPremiumMock => _isPremiumMock;
  bool get isQuickRitual => _isQuickRitual;

  void _loadSettings() {
    _isDarkMode = _storage.getBool(AppConstants.keyThemeMode) ?? false;
    _isPremiumMock = _storage.getBool(AppConstants.keyIsPremiumMock) ?? false;
    _isQuickRitual = _storage.getBool(AppConstants.keyRitualMode) ?? false;
    notifyListeners();
  }

  Future<void> toggleTheme(bool isDark) async {
    _isDarkMode = isDark;
    await _storage.setBool(AppConstants.keyThemeMode, isDark);
    notifyListeners();
  }

  Future<void> setPremiumMock(bool isPremium) async {
    _isPremiumMock = isPremium;
    await _storage.setBool(AppConstants.keyIsPremiumMock, isPremium);
    notifyListeners();
  }

  Future<void> setRitualMode(bool isQuick) async {
    _isQuickRitual = isQuick;
    await _storage.setBool(AppConstants.keyRitualMode, isQuick);
    notifyListeners();
  }

  Future<void> addHistoryItem(HistoryItem item) async {
    final List<String> currentList = _storage.getStringList(AppConstants.keyHistoryItems) ?? [];
    currentList.add(jsonEncode(item.toJson()));
    await _storage.setStringList(AppConstants.keyHistoryItems, currentList);
    notifyListeners();
  }

  List<HistoryItem> getHistoryItems() {
    final List<String> list = _storage.getStringList(AppConstants.keyHistoryItems) ?? [];
    return list.map((e) => HistoryItem.fromJson(jsonDecode(e))).toList();
  }

  Future<void> clearHistory() async {
    await _storage.remove(AppConstants.keyHistoryItems);
    notifyListeners();
  }
}

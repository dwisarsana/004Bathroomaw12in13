import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/storage/storage_service.dart';

class RitualProvider extends ChangeNotifier {
  final StorageService _storage;

  int _currentStep = 0;
  String? _selectedImagePath;
  String? _selectedStyleId;
  String? _selectedMaterialId;
  String? _selectedFixtureId;
  double _lightingTemp = 0.5; // 0.0 cool -> 1.0 warm
  int _ambienceLevel = 1; // 0: Minimal, 1: Balanced, 2: Luxury

  RitualProvider(this._storage) {
    _loadPreferences();
  }

  int get currentStep => _currentStep;
  String? get selectedImagePath => _selectedImagePath;
  String? get selectedStyleId => _selectedStyleId;
  String? get selectedMaterialId => _selectedMaterialId;
  String? get selectedFixtureId => _selectedFixtureId;
  double get lightingTemp => _lightingTemp;
  int get ambienceLevel => _ambienceLevel;

  void setStep(int step) {
    _currentStep = step;
    notifyListeners();
  }

  void selectImage(String path) {
    _selectedImagePath = path;
    notifyListeners();
  }

  void _loadPreferences() {
    _selectedStyleId = _storage.getString(AppConstants.keySelectedSpaStyle);
    _selectedMaterialId = _storage.getString(AppConstants.keySelectedMaterial);
    _selectedFixtureId = _storage.getString(AppConstants.keySelectedFixtureFinish);
    _lightingTemp = _storage.getDouble(AppConstants.keyLightingTemperature) ?? 0.5;
    _ambienceLevel = _storage.getInt(AppConstants.keyAmbienceLevel) ?? 1;
    notifyListeners();
  }

  void selectStyle(String id) {
    _selectedStyleId = id;
    _storage.setString(AppConstants.keySelectedSpaStyle, id);
    notifyListeners();
  }

  void selectMaterial(String id) {
    _selectedMaterialId = id;
    _storage.setString(AppConstants.keySelectedMaterial, id);
    notifyListeners();
  }

  void selectFixture(String id) {
    _selectedFixtureId = id;
    _storage.setString(AppConstants.keySelectedFixtureFinish, id);
    notifyListeners();
  }

  void setLightingTemp(double val) {
    _lightingTemp = val;
    _storage.setDouble(AppConstants.keyLightingTemperature, val);
    notifyListeners();
  }

  void setAmbienceLevel(int level) {
    _ambienceLevel = level;
    _storage.setInt(AppConstants.keyAmbienceLevel, level);
    notifyListeners();
  }

  void resetRitual() {
    _currentStep = 0;
    _selectedImagePath = null;
    // Don't reset persisted preferences unless explicitly asked?
    // "Start New" implies a new flow, but maybe keep defaults or reset to what was saved?
    // User expects to start fresh or continue?
    // "Sanctuary Entry... Tap -> Hero transition to Production Flow."
    // If I reset here, I lose the persisted values if I just loaded them.
    // But "Ritual" implies a process.
    // I'll keep the persisted values as defaults, but maybe reset current selection if I want fresh start?
    // The prompt says "Persist selected_spa_style".
    // If I click "Start New", maybe I should clear them?
    // I'll leave them as is (sticky preferences).
    notifyListeners();
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/settings_storage.dart';

class SettingsState {
  final String themeMode; // system, light, dark
  final String unit;      // metric, imperial

  SettingsState({
    required this.themeMode,
    required this.unit,
  });

  SettingsState copyWith({
    String? themeMode,
    String? unit,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      unit: unit ?? this.unit,
    );
  }
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  SettingsNotifier()
      : super(SettingsState(themeMode: "system", unit: "metric")) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    final theme = await SettingsStorage.loadTheme();
    final unit = await SettingsStorage.loadUnit();

    state = SettingsState(themeMode: theme, unit: unit);
  }

  Future<void> setTheme(String mode) async {
    await SettingsStorage.saveTheme(mode);
    state = state.copyWith(themeMode: mode);
  }

  Future<void> setUnit(String unit) async {
    await SettingsStorage.saveUnit(unit);
    state = state.copyWith(unit: unit);
  }
}

final settingsProvider =
StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  return SettingsNotifier();
});

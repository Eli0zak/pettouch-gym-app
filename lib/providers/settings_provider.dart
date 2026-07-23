import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/local_storage_service.dart';

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, Map<String, dynamic>>(
  (ref) => SettingsNotifier(),
);

class SettingsNotifier extends StateNotifier<Map<String, dynamic>> {
  SettingsNotifier() : super({}) {
    _load();
  }

  Future<void> _load() async {
    state = await LocalStorageService.getSettings();
  }

  Future<void> update(Map<String, dynamic> patch) async {
    final next = {...state, ...patch};
    await LocalStorageService.saveSettings(next);
    state = next;
  }

  Future<void> setUnit(String unit) => update({'unit': unit});
  Future<void> setThemeMode(String mode) => update({'theme': mode});

  String get unit => (state['unit'] as String?) ?? 'kg';
  String get themeMode => (state['theme'] as String?) ?? 'dark';
}

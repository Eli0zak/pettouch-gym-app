import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/workout_log_model.dart';
import '../models/inbody_log_model.dart';

class LocalStorageService {
  static const _logsKey = 'local_logs';
  static const _inbodyKey = 'inbody_logs';
  static const _settingsKey = 'settings';

  static Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  // ── Logs (Offline) ─────────────────────────────────────────
  static Future<List<WorkoutLog>> getLocalLogs() async {
    final prefs = await _prefs;
    final raw = prefs.getStringList(_logsKey) ?? [];
    return raw.map((s) => WorkoutLog.fromLocalJson(jsonDecode(s))).toList();
  }

  static Future<void> saveLocalLog(WorkoutLog log) async {
    final prefs = await _prefs;
    final existing = prefs.getStringList(_logsKey) ?? [];
    existing.add(jsonEncode(log.toLocalJson()));
    await prefs.setStringList(_logsKey, existing);
  }

  static Future<void> markLogsSynced() async {
    final prefs = await _prefs;
    final all = await getLocalLogs();
    final updated = all.map((l) {
      if (!l.synced) {
        return WorkoutLog(
          id: l.id,
          exerciseId: l.exerciseId,
          weight: l.weight,
          sets: l.sets,
          reps: l.reps,
          createdAt: l.createdAt,
          notes: l.notes,
          synced: true,
        );
      }
      return l;
    }).toList();
    await prefs.setStringList(
      _logsKey,
      updated.map((l) => jsonEncode(l.toLocalJson())).toList(),
    );
  }

  // ── InBody Logs (Offline) ──────────────────────────────────
  static Future<List<InBodyLog>> getLocalInBodyLogs() async {
    final prefs = await _prefs;
    final raw = prefs.getStringList(_inbodyKey) ?? [];
    return raw.map((s) => InBodyLog.fromLocalJson(jsonDecode(s))).toList();
  }

  static Future<void> saveLocalInBodyLog(InBodyLog log) async {
    final prefs = await _prefs;
    final existing = prefs.getStringList(_inbodyKey) ?? [];
    existing.add(jsonEncode(log.toLocalJson()));
    await prefs.setStringList(_inbodyKey, existing);
  }

  static Future<void> markInBodyLogsSynced() async {
    final prefs = await _prefs;
    final all = await getLocalInBodyLogs();
    final updated = all.map((l) {
      if (!l.synced) {
        return InBodyLog(
          id: l.id,
          weight: l.weight,
          muscleMass: l.muscleMass,
          bodyFatMass: l.bodyFatMass,
          bodyFatPercentage: l.bodyFatPercentage,
          waterPercentage: l.waterPercentage,
          visceralFatLevel: l.visceralFatLevel,
          bmr: l.bmr,
          notes: l.notes,
          createdAt: l.createdAt,
          synced: true,
        );
      }
      return l;
    }).toList();
    await prefs.setStringList(
      _inbodyKey,
      updated.map((l) => jsonEncode(l.toLocalJson())).toList(),
    );
  }

  // ── Settings ───────────────────────────────────────────────
  static Future<Map<String, dynamic>> getSettings() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_settingsKey);
    if (raw == null) return {};
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  static Future<void> saveSettings(Map<String, dynamic> settings) async {
    final prefs = await _prefs;
    await prefs.setString(_settingsKey, jsonEncode(settings));
  }
}

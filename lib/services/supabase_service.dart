import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/exercise_model.dart';
import '../models/workout_log_model.dart';
import '../models/inbody_log_model.dart';

class SupabaseService {
  static SupabaseClient get _client => Supabase.instance.client;

  // ── Exercises ──────────────────────────────────────────────
  static Future<List<Exercise>> fetchExercises() async {
    final res = await _client.from('exercises').select().order('name');
    return (res as List).map((e) => Exercise.fromJson(e)).toList();
  }

  // ── Logs ───────────────────────────────────────────────────
  static Future<void> insertLog(WorkoutLog log) async {
    final payload = log.toJson()..remove('id')..remove('notes');
    await _client.from('daily_logs').insert(payload);
  }

  static Future<List<WorkoutLog>> fetchLogs() async {
    final res = await _client
        .from('daily_logs')
        .select('*, exercises(name)')
        .order('created_at', ascending: false);
    return (res as List).map((e) => WorkoutLog.fromJson(e)).toList();
  }

  static Future<List<WorkoutLog>> fetchLogsForExercise(int exerciseId,
      {int limit = 20}) async {
    final res = await _client
        .from('daily_logs')
        .select()
        .eq('exercise_id', exerciseId)
        .order('created_at', ascending: false)
        .limit(limit);
    return (res as List).map((e) => WorkoutLog.fromJson(e)).toList();
  }

  // ── InBody / Weight Metrics ────────────────────────────────
  static Future<void> insertInBodyLog(InBodyLog log) async {
    await _client.from('inbody_logs').insert(log.toJson()..remove('id'));
  }

  static Future<List<InBodyLog>> fetchInBodyLogs() async {
    final res = await _client
        .from('inbody_logs')
        .select()
        .order('created_at', ascending: false);
    return (res as List).map((e) => InBodyLog.fromJson(e)).toList();
  }
}

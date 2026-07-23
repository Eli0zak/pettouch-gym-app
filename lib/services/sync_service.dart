import 'supabase_service.dart';
import 'local_storage_service.dart';
import '../models/workout_log_model.dart';

class SyncService {
  static Future<bool> syncPendingLogs() async {
    try {
      final local = await LocalStorageService.getLocalLogs();
      final pending = local.where((l) => !l.synced).toList();

      if (pending.isEmpty) return true;

      for (final log in pending) {
        await SupabaseService.insertLog(log);
      }

      await LocalStorageService.markLogsSynced();
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<List<WorkoutLog>> getAllLogs() async {
    final local = await LocalStorageService.getLocalLogs();
    try {
      final remote = await SupabaseService.fetchLogs();
      final merged = [...remote];
      for (final l in local) {
        if (!merged.any((r) =>
            r.exerciseId == l.exerciseId &&
            r.createdAt == l.createdAt &&
            r.weight == l.weight)) {
          merged.add(l);
        }
      }
      merged.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return merged;
    } catch (e) {
      return local..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    }
  }
}

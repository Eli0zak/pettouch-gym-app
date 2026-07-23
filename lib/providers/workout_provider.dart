import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/workout_log_model.dart';
import '../services/sync_service.dart';
import '../services/local_storage_service.dart';

final workoutLogsProvider =
    StateNotifierProvider<WorkoutLogsNotifier, AsyncValue<List<WorkoutLog>>>(
  (ref) => WorkoutLogsNotifier(),
);

class WorkoutLogsNotifier extends StateNotifier<AsyncValue<List<WorkoutLog>>> {
  WorkoutLogsNotifier() : super(const AsyncValue.loading()) {
    loadLogs();
  }

  Future<void> loadLogs() async {
    state = const AsyncValue.loading();
    try {
      final logs = await SyncService.getAllLogs();
      state = AsyncValue.data(logs);
    } catch (e, s) {
      state = AsyncValue.error(e, s);
    }
  }

  Future<void> addLog(WorkoutLog log) async {
    await LocalStorageService.saveLocalLog(log);
    await loadLogs();
  }

  Future<bool> sync() async {
    final ok = await SyncService.syncPendingLogs();
    await loadLogs();
    return ok;
  }
}

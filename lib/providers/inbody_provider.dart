import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/inbody_log_model.dart';
import '../services/sync_service.dart';
import '../services/local_storage_service.dart';

final inBodyLogsProvider =
    StateNotifierProvider<InBodyLogsNotifier, AsyncValue<List<InBodyLog>>>(
  (ref) => InBodyLogsNotifier(),
);

class InBodyLogsNotifier extends StateNotifier<AsyncValue<List<InBodyLog>>> {
  InBodyLogsNotifier() : super(const AsyncValue.loading()) {
    loadLogs();
  }

  Future<void> loadLogs() async {
    state = const AsyncValue.loading();
    try {
      final logs = await SyncService.getAllInBodyLogs();
      state = AsyncValue.data(logs);
    } catch (e, s) {
      state = AsyncValue.error(e, s);
    }
  }

  Future<void> addLog(InBodyLog log) async {
    await LocalStorageService.saveLocalInBodyLog(log);
    await loadLogs();
    // Attempt background sync
    SyncService.syncPendingInBodyLogs().then((_) => loadLogs());
  }

  Future<bool> sync() async {
    final ok = await SyncService.syncPendingInBodyLogs();
    await loadLogs();
    return ok;
  }
}

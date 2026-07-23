import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/exercise_model.dart';
import '../services/supabase_service.dart';

final exercisesProvider = FutureProvider<List<Exercise>>((ref) async {
  try {
    return await SupabaseService.fetchExercises();
  } catch (e) {
    // fallback: empty, UI shows add-custom
    return [];
  }
});

final exerciseByIdProvider = Provider.family<AsyncValue<Exercise?>, int>(
  (ref, id) {
    final list = ref.watch(exercisesProvider);
    return list.when(
      data: (exercises) => AsyncValue.data(
        exercises.where((e) => e.id == id).firstOrNull,
      ),
      loading: () => const AsyncValue.loading(),
      error: (e, s) => AsyncValue.error(e, s),
    );
  },
);

final exercisesByGroupProvider = Provider.family<AsyncValue<List<Exercise>>, String>(
  (ref, group) {
    final list = ref.watch(exercisesProvider);
    return list.when(
      data: (exercises) => AsyncValue.data(
        exercises.where((e) => e.muscleGroup == group).toList(),
      ),
      loading: () => const AsyncValue.loading(),
      error: (e, s) => AsyncValue.error(e, s),
    );
  },
);

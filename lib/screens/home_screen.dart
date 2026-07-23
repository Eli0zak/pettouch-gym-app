import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/exercise_model.dart';
import '../models/workout_log_model.dart';
import '../providers/exercise_provider.dart';
import '../providers/workout_provider.dart';
import '../providers/inbody_provider.dart';
import '../providers/settings_provider.dart';
import 'log_workout_screen.dart';
import 'history_screen.dart';
import 'inbody_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(workoutLogsProvider);
    final exercisesAsync = ref.watch(exercisesProvider);
    final inbodyAsync = ref.watch(inBodyLogsProvider);
    final settings = ref.watch(settingsProvider);
    final unit = settings['unit'] as String? ?? 'kg';
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text('إليوفت', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'تتبع Weight & InBody',
            icon: const Icon(Icons.monitor_weight_outlined, color: Colors.deepPurpleAccent),
            onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const InBodyScreen()),
            ),
          ),
          IconButton(
            tooltip: 'سجل التمارين',
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const HistoryScreen()),
            ),
          ),
          IconButton(
            tooltip: 'الإعدادات',
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatsCard(context, logsAsync, inbodyAsync, unit),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('التمارين المتاحة في قاعدة البيانات', style: theme.textTheme.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.refresh, size: 20, color: Colors.grey),
                  onPressed: () => ref.invalidate(exercisesProvider),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: exercisesAsync.when(
                data: (exercises) {
                  if (exercises.isEmpty) {
                    return Center(
                      child: Text(
                        'لا يوجد تمارين حالية. قم بإضافة التمارين في Supabase.',
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                    );
                  }
                  return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 160,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: exercises.length,
                    itemBuilder: (ctx, i) => _ExerciseCard(
                      exercise: exercises[i],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => LogWorkoutScreen(exercise: exercises[i]),
                        ),
                      ),
                    ),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, s) => const Center(
                  child: Text('خطأ في الاتصال بقاعدة البيانات', style: TextStyle(color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCard(
    BuildContext context,
    AsyncValue<List<WorkoutLog>> logsAsync,
    AsyncValue<List<dynamic>> inbodyAsync,
    String unit,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A1A), Color(0xFF262626)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF333333), width: 1),
      ),
      child: logsAsync.when(
        data: (logs) {
          final today = DateTime.now();
          final todayLogs = logs.where((l) {
            final d = l.createdAt;
            return d.year == today.year && d.month == today.month && d.day == today.day;
          }).toList();
          final totalSets = todayLogs.fold<int>(0, (sum, l) => sum + l.sets);

          final latestWeightStr = inbodyAsync.when(
            data: (inbodyLogs) {
              if (inbodyLogs.isEmpty) return '--';
              final first = inbodyLogs.first;
              return '${first.weight.toStringAsFixed(1)} $unit';
            },
            loading: () => '...',
            error: (e, s) => '--',
          );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('إحصائيات اليوم والوزن', style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
                  InkWell(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const InBodyScreen())),
                    child: Text('InBody Tracker ➔', style: TextStyle(color: Colors.deepPurpleAccent.shade100, fontSize: 12)),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _Stat(label: 'سيتس اليوم', value: '$totalSets'),
                  const SizedBox(width: 20),
                  _Stat(label: 'تمارين اليوم', value: '${todayLogs.length}'),
                  const SizedBox(width: 20),
                  _Stat(label: 'الوزن الحالي', value: latestWeightStr),
                ],
              ),
            ],
          );
        },
        loading: () => const SizedBox.shrink(),
        error: (e, s) => const SizedBox.shrink(),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  final Exercise exercise;
  final VoidCallback onTap;
  const _ExerciseCard({required this.exercise, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final name = exercise.name;
    final group = exercise.muscleGroup;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF141414),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF262626)),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              _iconForGroup(group),
              color: Colors.deepPurpleAccent,
              size: 28,
            ),
            const SizedBox(height: 10),
            Text(
              name,
              style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              group,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconForGroup(String group) {
    switch (group.toLowerCase()) {
      case 'chest':
        return Icons.fitness_center;
      case 'back':
        return Icons.arrow_back;
      case 'legs':
        return Icons.directions_run;
      case 'shoulders':
        return Icons.accessibility;
      case 'arms':
        return Icons.sports_handball;
      case 'core':
        return Icons.circle_outlined;
      default:
        return Icons.fitness_center;
    }
  }
}

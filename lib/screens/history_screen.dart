import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/workout_provider.dart';
import '../providers/exercise_provider.dart';
import '../providers/settings_provider.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(workoutLogsProvider);
    final exercisesAsync = ref.watch(exercisesProvider);
    final settings = ref.watch(settingsProvider);
    final unit = settings['unit'] as String? ?? 'kg';

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text('تاريخ التمرين', style: TextStyle(fontSize: 18)),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () async {
              if (!context.mounted) return;
              final ok = await ref.read(workoutLogsProvider.notifier).sync();
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(ok ? 'تم المزامنة' : 'مفيش نت يا زوز')),
              );
            },
          ),
        ],
      ),
      body: logsAsync.when(
        data: (logs) {
          if (logs.isEmpty) {
            return Center(
              child: Text(
                'لسه ما سجلتش تمرين',
                style: TextStyle(color: Colors.grey.shade500),
              ),
            );
          }

          return exercisesAsync.when(
            data: (exercises) {
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: logs.length,
                itemBuilder: (ctx, i) {
                  final log = logs[i];
                  final exercise = exercises.where((e) => e.id == log.exerciseId).firstOrNull;
                  final dateStr = DateFormat('dd/MM - HH:mm').format(log.createdAt);
                  final isSynced = log.synced;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF141414),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF262626)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isSynced ? Colors.green : Colors.orange,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                exercise?.name ?? 'Exercise #${log.exerciseId}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${log.sets} sets × ${log.reps} reps @ ${log.weight.toStringAsFixed(1)} $unit',
                                style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                              ),
                              if (log.notes != null && log.notes!.isNotEmpty)
                                Text(
                                  log.notes!,
                                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                                ),
                            ],
                          ),
                        ),
                        Text(
                          dateStr,
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, s) => const Center(
              child: Text('غلط', style: TextStyle(color: Colors.white)),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => const Center(
          child: Text('مشكلة في التحميل', style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}

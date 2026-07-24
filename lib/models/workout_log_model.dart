class WorkoutLog {
  final int? id;
  final int exerciseId;
  final double weight;
  final int sets;
  final int reps;
  final DateTime createdAt;
  final String? notes;
  final bool synced;

  WorkoutLog({
    this.id,
    required this.exerciseId,
    required this.weight,
    required this.sets,
    required this.reps,
    required this.createdAt,
    this.notes,
    this.synced = false,
  });

  factory WorkoutLog.fromJson(Map<String, dynamic> json) => WorkoutLog(
        id: json['id'] as int?,
        exerciseId: json['exercise_id'] as int,
        weight: (json['weight'] as num).toDouble(),
        sets: json['sets'] as int,
        reps: json['reps'] as int,
        createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
        notes: json['notes'] as String?,
        synced: true,
      );

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'exercise_id': exerciseId,
        'weight': weight,
        'sets': sets,
        'reps': reps,
        'created_at': createdAt.toUtc().toIso8601String(),
        if (notes != null) 'notes': notes,
      };

  Map<String, dynamic> toLocalJson() => {
        ...toJson(),
        'synced': synced ? 1 : 0,
      };

  factory WorkoutLog.fromLocalJson(Map<String, dynamic> json) => WorkoutLog(
        id: json['id'] as int?,
        exerciseId: json['exercise_id'] as int,
        weight: (json['weight'] as num).toDouble(),
        sets: json['sets'] as int,
        reps: json['reps'] as int,
        createdAt: DateTime.parse(json['created_at'] as String),
        notes: json['notes'] as String?,
        synced: (json['synced'] as int?) == 1,
      );
}

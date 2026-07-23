import 'exercise_model.dart';

class Routine {
  final int? id;
  final String name;
  final List<RoutineExercise> exercises;
  final DateTime createdAt;

  Routine({
    this.id,
    required this.name,
    required this.exercises,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Routine.fromJson(Map<String, dynamic> json, List<RoutineExercise> exercises) => Routine(
        id: json['id'] as int?,
        name: json['name'] as String,
        exercises: exercises,
        createdAt: DateTime.parse(json['created_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'name': name,
        'created_at': createdAt.toUtc().toIso8601String(),
      };
}

class RoutineExercise {
  final int? id;
  final int exerciseId;
  final int order;
  final Exercise? exercise;

  RoutineExercise({
    this.id,
    required this.exerciseId,
    required this.order,
    this.exercise,
  });

  factory RoutineExercise.fromJson(Map<String, dynamic> json) => RoutineExercise(
        id: json['id'] as int?,
        exerciseId: json['exercise_id'] as int,
        order: json['order'] as int,
      );

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'exercise_id': exerciseId,
        'order': order,
      };
}

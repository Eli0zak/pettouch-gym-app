class Exercise {
  final int id;
  final String name;
  final String? videoUrl;
  final String? description;
  final String muscleGroup;
  final String? icon;

  Exercise({
    required this.id,
    required this.name,
    this.videoUrl,
    this.description,
    required this.muscleGroup,
    this.icon,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
        id: json['id'] as int,
        name: json['name'] as String,
        videoUrl: json['video_url'] as String?,
        description: json['description'] as String?,
        muscleGroup: json['muscle_group'] as String? ?? 'Other',
        icon: json['icon'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'video_url': videoUrl,
        'description': description,
        'muscle_group': muscleGroup,
        'icon': icon,
      };
}

class Exercise {
  final int id;
  final String name;
  final String videoUrl;
  Exercise({required this.id, required this.name, required this.videoUrl});
  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(id: json['id'], name: json['name'], videoUrl: json['video_url'] ?? '');
}

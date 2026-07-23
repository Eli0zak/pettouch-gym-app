class InBodyLog {
  final int? id;
  final double weight;
  final double? muscleMass;
  final double? bodyFatMass;
  final double? bodyFatPercentage;
  final double? waterPercentage;
  final int? visceralFatLevel;
  final int? bmr;
  final String? notes;
  final DateTime createdAt;
  final bool synced;

  InBodyLog({
    this.id,
    required this.weight,
    this.muscleMass,
    this.bodyFatMass,
    this.bodyFatPercentage,
    this.waterPercentage,
    this.visceralFatLevel,
    this.bmr,
    this.notes,
    required this.createdAt,
    this.synced = false,
  });

  factory InBodyLog.fromJson(Map<String, dynamic> json) => InBodyLog(
        id: json['id'] as int?,
        weight: (json['weight'] as num).toDouble(),
        muscleMass: (json['muscle_mass'] as num?)?.toDouble(),
        bodyFatMass: (json['body_fat_mass'] as num?)?.toDouble(),
        bodyFatPercentage: (json['body_fat_percentage'] as num?)?.toDouble(),
        waterPercentage: (json['water_percentage'] as num?)?.toDouble(),
        visceralFatLevel: json['visceral_fat_level'] as int?,
        bmr: json['bmr'] as int?,
        notes: json['notes'] as String?,
        createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
        synced: true,
      );

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'weight': weight,
        if (muscleMass != null) 'muscle_mass': muscleMass,
        if (bodyFatMass != null) 'body_fat_mass': bodyFatMass,
        if (bodyFatPercentage != null) 'body_fat_percentage': bodyFatPercentage,
        if (waterPercentage != null) 'water_percentage': waterPercentage,
        if (visceralFatLevel != null) 'visceral_fat_level': visceralFatLevel,
        if (bmr != null) 'bmr': bmr,
        if (notes != null) 'notes': notes,
        'created_at': createdAt.toUtc().toIso8601String(),
      };

  Map<String, dynamic> toLocalJson() => {
        ...toJson(),
        'synced': synced ? 1 : 0,
      };

  factory InBodyLog.fromLocalJson(Map<String, dynamic> json) => InBodyLog(
        id: json['id'] as int?,
        weight: (json['weight'] as num).toDouble(),
        muscleMass: (json['muscle_mass'] as num?)?.toDouble(),
        bodyFatMass: (json['body_fat_mass'] as num?)?.toDouble(),
        bodyFatPercentage: (json['body_fat_percentage'] as num?)?.toDouble(),
        waterPercentage: (json['water_percentage'] as num?)?.toDouble(),
        visceralFatLevel: json['visceral_fat_level'] as int?,
        bmr: json['bmr'] as int?,
        notes: json['notes'] as String?,
        createdAt: DateTime.parse(json['created_at'] as String),
        synced: (json['synced'] as int?) == 1,
      );
}
